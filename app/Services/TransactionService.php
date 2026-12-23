<?php

namespace App\Services;

use App\Exceptions\CheckoutException;
use App\Models\CafeOrder;
use App\Models\OrderItem;
use App\Models\Product;
use App\Models\Schedule;
use App\Models\Ticket;
use App\Models\Transaction;
use App\Models\User;
use App\Models\Voucher;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;
use Throwable;
use Xendit\Invoice\CreateInvoiceRequest;
use Xendit\Invoice\InvoiceApi;

/**
 * The only place that changes what a transaction contains or whether it is
 * pending, paid or cancelled.
 *
 * Every change locks the transaction row first, so a webhook, a status poll and
 * a double click that arrive together are handled one after another.
 */
class TransactionService
{
    /** Xendit reports SETTLED instead of PAID once the money has been forwarded. */
    public const PAID_STATUSES = ['PAID', 'SETTLED'];

    public function __construct(private InvoiceApi $invoices) {}

    // === Contents ===

    /** @param array<int, array{product_id: int, quantity: int}> $items */
    public function addFnb(Transaction $transaction, array $items): void
    {
        DB::transaction(fn () => $this->addItems($this->lockEditable($transaction), $items));
    }

    public function removeFnb(Transaction $transaction, OrderItem $item): void
    {
        DB::transaction(function () use ($transaction, $item) {
            $locked = $this->lockEditable($transaction);
            $item = $locked->orderItems()->with('product')->findOrFail($item->id);

            $item->product->incrementStock($item->quantity);
            $item->delete();
            $this->recalculate($locked);
        });
    }

    /**
     * Take products out of stock and put them on the order. Runs inside the
     * caller's database transaction.
     *
     * @param array<int, array{product_id: int, quantity: int}> $items
     */
    public function addItems(Transaction $transaction, array $items): void
    {
        // A fixed order keeps two carts with the same products from deadlocking.
        foreach (collect($items)->sortBy('product_id') as $item) {
            $product = Product::lockForUpdate()->findOrFail($item['product_id']);
            $quantity = (int) $item['quantity'];

            if (! $product->hasStock($quantity)) {
                throw new CheckoutException("Stok {$product->name} tidak mencukupi.");
            }

            $line = $transaction->orderItems()->firstOrNew(['product_id' => $product->id], ['price' => $product->price]);
            $line->quantity += $quantity;
            $line->subtotal += $product->price * $quantity;
            $line->save();

            $product->decrementStock($quantity);
        }

        $this->recalculate($transaction);
    }

    public function applyVoucher(Transaction $transaction, string $code): Transaction
    {
        return DB::transaction(function () use ($transaction, $code) {
            $locked = $this->lockEditable($transaction);

            // Locking the voucher stops one customer from claiming it on two orders at once.
            $voucher = Voucher::where('code', strtoupper(trim($code)))->lockForUpdate()->first()
                ?? throw new CheckoutException('Kode voucher tidak ditemukan.');

            if ($reason = $voucher->rejectionReason($locked, $this->discountable($locked, $voucher))) {
                throw new CheckoutException($reason);
            }

            $this->recalculate($locked->setRelation('voucher', $voucher));

            return $locked;
        });
    }

    public function removeVoucher(Transaction $transaction): void
    {
        DB::transaction(fn () => $this->recalculate($this->lockEditable($transaction)->setRelation('voucher', null)));
    }

    /**
     * Recheck the voucher just before payment.
     *
     * @return bool whether the total changed
     */
    public function refreshTotal(Transaction $transaction): bool
    {
        return DB::transaction(function () use ($transaction) {
            $locked = $this->lockEditable($transaction);
            $before = $locked->grand_total;
            $this->recalculate($locked);

            return $locked->grand_total !== $before;
        });
    }

    // === Payment ===

    public function payWithBalance(Transaction $transaction): void
    {
        DB::transaction(function () use ($transaction) {
            $locked = $this->lockEditable($transaction);
            $payer = User::lockForUpdate()->findOrFail($locked->user_id);

            if ($payer->balance < $locked->grand_total) {
                throw new CheckoutException('Saldo Cinevora tidak mencukupi. Silakan top up saldo Anda.');
            }

            $payer->decrement('balance', $locked->grand_total);
            $this->settle($locked, 'Cinevora Balance');
        });
    }

    /** Create the Xendit invoice and return its payment page. */
    public function createInvoice(Transaction $transaction): string
    {
        return DB::transaction(function () use ($transaction) {
            $locked = $this->lockPending($transaction);

            // A second click gets the same invoice instead of a new one.
            if ($locked->xendit_invoice_url) {
                return $locked->xendit_invoice_url;
            }

            $locked->load('tickets.schedule.movie', 'user');
            $movie = $locked->tickets->first()?->schedule?->movie?->title ?? 'Pesanan Kafe';

            try {
                $invoice = $this->invoices->createInvoice(new CreateInvoiceRequest([
                    'external_id' => $locked->invoice_number,
                    'amount' => $locked->grand_total,
                    'description' => "Pembayaran Cinevora - {$movie}",
                    // The invoice must not outlive the seats it pays for.
                    'invoice_duration' => max(60, $locked->remaining_seconds),
                    'currency' => 'IDR',
                    'customer' => ['given_names' => $locked->user->name, 'email' => $locked->user->email],
                    'success_redirect_url' => route('checkout.invoice', $locked),
                    'failure_redirect_url' => route('checkout.index', $locked),
                ]));
            } catch (Throwable $e) {
                report($e);
                throw new CheckoutException('Gagal membuat invoice pembayaran. Silakan coba lagi sebentar lagi.');
            }

            $locked->update(['xendit_invoice_id' => $invoice->getId(), 'xendit_invoice_url' => $invoice->getInvoiceUrl()]);

            return $invoice->getInvoiceUrl();
        });
    }

    /** Leave Xendit for another method. Refuses when the invoice cannot be closed, as it may just have been paid. */
    public function closeInvoice(Transaction $transaction): void
    {
        if (! $transaction->xendit_invoice_id) {
            return;
        }

        try {
            $this->invoices->expireInvoice($transaction->xendit_invoice_id);
        } catch (Throwable $e) {
            report($e);
            throw new CheckoutException('Invoice Xendit belum bisa ditutup. Silakan coba lagi sebentar lagi.');
        }

        $transaction->update(['xendit_invoice_id' => null, 'xendit_invoice_url' => null]);
    }

    /** Ask Xendit directly, in case the webhook never arrived. */
    public function syncFromXendit(Transaction $transaction): void
    {
        try {
            $invoice = $this->invoices->getInvoiceById($transaction->xendit_invoice_id);
        } catch (Throwable $e) {
            report($e);

            return;
        }

        if (in_array($invoice->getStatus(), self::PAID_STATUSES, true)) {
            $this->markAsPaid($transaction, $invoice->getPaymentMethod() ?? 'Xendit', (int) $invoice->getAmount());
        }
    }

    /**
     * Apply a confirmed Xendit payment. Safe to call more than once.
     *
     * @return bool whether the transaction is paid afterwards
     */
    public function markAsPaid(Transaction $transaction, string $method, int $amount): bool
    {
        $scheduleId = $transaction->tickets()->value('schedule_id');

        return DB::transaction(function () use ($transaction, $method, $amount, $scheduleId) {
            // Booking locks the schedule first, so do the same here.
            if ($scheduleId) {
                Schedule::withTrashed()->lockForUpdate()->find($scheduleId);
            }

            $locked = Transaction::lockForUpdate()->findOrFail($transaction->id);

            if ($locked->status === 'paid') {
                return true;
            }

            $problem = match (true) {
                $locked->status !== 'pending' => 'transaction is already cancelled',
                $amount < $locked->grand_total => 'amount is lower than the total',
                $locked->isExpired() && $this->seatsWereResold($locked) => 'seats were sold to someone else after it expired',
                default => null,
            };

            if ($problem) {
                Log::error("Xendit payment needs a manual refund: {$problem}", [
                    'invoice_number' => $locked->invoice_number, 'amount' => $amount, 'grand_total' => $locked->grand_total,
                ]);

                return false;
            }

            $this->settle($locked, $method);

            return true;
        });
    }

    // === Cancellation ===

    /**
     * Cancel a pending transaction and return its stock.
     *
     * @return bool false when it was no longer pending
     */
    public function cancel(Transaction $transaction): bool
    {
        $openInvoice = null;

        $cancelled = DB::transaction(function () use ($transaction, &$openInvoice) {
            $locked = Transaction::lockForUpdate()->findOrFail($transaction->id);

            if ($locked->status !== 'pending') {
                return false;
            }

            foreach ($locked->orderItems()->with('product')->orderBy('product_id')->get() as $item) {
                $item->product->incrementStock($item->quantity);
            }

            $openInvoice = $locked->isExpired() ? null : $locked->xendit_invoice_id;
            $locked->update(['status' => 'cancelled', 'expires_at' => null]);

            return true;
        });

        if ($openInvoice) {
            rescue(fn () => $this->invoices->expireInvoice($openInvoice));
        }

        return $cancelled;
    }

    /**
     * Cancel, unless Xendit already has the money and the webhook is still on its way.
     *
     * @return bool false when it was paid or already closed
     */
    public function cancelUnlessPaid(Transaction $transaction): bool
    {
        if ($transaction->status === 'pending' && $transaction->xendit_invoice_id) {
            $this->syncFromXendit($transaction);
        }

        return $this->cancel($transaction);
    }

    /**
     * Return stock held by expired transactions. Called right before stock and
     * seats are needed, because nothing runs the scheduler on Vercel.
     */
    public function cancelExpired(int $limit = 50): int
    {
        return Transaction::expired()
            // Leave a few minutes for a webhook that is still on its way.
            ->where(fn ($q) => $q->whereNull('xendit_invoice_id')->orWhere('expires_at', '<', now()->subMinutes(5)))
            ->oldest('expires_at')
            ->limit($limit)
            ->get()
            ->filter(fn (Transaction $transaction) => $this->cancel($transaction))
            ->count();
    }

    // === Helpers ===

    private function lockPending(Transaction $transaction): Transaction
    {
        $locked = Transaction::lockForUpdate()->findOrFail($transaction->id);

        if ($locked->status !== 'pending' || $locked->isExpired()) {
            throw new CheckoutException('Transaksi ini sudah diproses atau kedaluwarsa.');
        }

        return $locked;
    }

    /** Lock a transaction whose contents may still change: an open invoice already fixes the amount. */
    private function lockEditable(Transaction $transaction): Transaction
    {
        $locked = $this->lockPending($transaction);

        if ($locked->xendit_invoice_id) {
            throw new CheckoutException('Invoice pembayaran sudah dibuat, jadi pesanan tidak bisa diubah. Batalkan transaksi ini untuk memesan ulang.');
        }

        return $locked;
    }

    private function settle(Transaction $locked, string $method): void
    {
        $locked->update([
            'status' => 'paid',
            'paid_at' => now(),
            'expires_at' => null,
            'payment_method' => $method,
            'booking_code' => Transaction::generateBookingCode(),
        ]);

        if ($locked->voucher_id) {
            Voucher::whereKey($locked->voucher_id)->whereColumn('used_count', '<', 'quota')->increment('used_count');
        }

        if ($locked->orderItems()->exists()) {
            CafeOrder::firstOrCreate(['transaction_id' => $locked->id], ['status' => 'pending']);
        }
    }

    /** Recompute the totals and drop a voucher that no longer applies. */
    private function recalculate(Transaction $locked): void
    {
        $total = $locked->tickets()->sum('price') + $locked->orderItems()->sum('subtotal');
        $voucher = $locked->voucher;
        $discount = 0;

        if ($voucher) {
            $amount = $this->discountable($locked, $voucher);
            $voucher = $voucher->rejectionReason($locked, $amount) ? null : $voucher;
            $discount = $voucher?->calculateDiscount($amount) ?? 0;
        }

        $locked->update([
            'voucher_id' => $voucher?->id,
            'total' => $total,
            'discount' => $discount,
            'grand_total' => max(0, $total - $discount),
        ]);
    }

    /** The part of the order a voucher counts towards. */
    private function discountable(Transaction $transaction, Voucher $voucher): int
    {
        $tickets = $voucher->target === 'fnb' ? 0 : $transaction->tickets()->sum('price');
        $fnb = $voucher->target === 'ticket' ? 0 : $transaction->orderItems()->sum('subtotal');

        return $tickets + $fnb;
    }

    private function seatsWereResold(Transaction $transaction): bool
    {
        return $transaction->tickets->contains(fn (Ticket $ticket) => Ticket::where('schedule_id', $ticket->schedule_id)
            ->where('seat_id', $ticket->seat_id)
            ->where('transaction_id', '!=', $transaction->id)
            ->whereHas('transaction', fn ($q) => $q->active())
            ->exists());
    }
}
