<?php

namespace App\Http\Controllers;

use App\Models\OrderItem;
use App\Models\Product;
use App\Models\Transaction;
use App\Services\TransactionService;
use chillerlan\QRCode\Common\EccLevel;
use chillerlan\QRCode\Output\QROutputInterface;
use chillerlan\QRCode\QRCode;
use chillerlan\QRCode\QROptions;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Cache;

class TransactionController extends Controller
{
    public function __construct(private TransactionService $transactions) {}

    /**
     * Show checkout page for a transaction.
     */
    public function index(Transaction $transaction)
    {
        $this->authorizeOwner($transaction);
        $this->rejectExpired($transaction);

        $transaction->load(['tickets.schedule.movie', 'tickets.seat', 'tickets.schedule.studio.cinema', 'orderItems.product', 'voucher']);

        $products = Product::available()
            ->whereHas('category', fn ($q) => $q->where('is_active', true))
            ->with('category')
            ->get()
            ->filter(fn (Product $product) => $product->hasStock())
            ->values();

        return view('checkout.index', compact('transaction', 'products'));
    }

    public function addFnb(Request $request, Transaction $transaction)
    {
        $this->authorizeOwner($transaction);
        $this->rejectExpired($transaction);

        $validated = $request->validate([
            'items' => 'required|array|min:1|max:50',
            'items.*.product_id' => 'required|integer|exists:products,id',
            'items.*.quantity' => 'required|integer|min:1|max:10',
        ]);

        $this->transactions->addFnb($transaction, $validated['items']);

        return back()->with('success', 'Item F&B berhasil ditambahkan.');
    }

    public function removeFnb(Transaction $transaction, OrderItem $orderItem)
    {
        $this->authorizeOwner($transaction);
        abort_if($orderItem->transaction_id !== $transaction->id, 403);

        $this->transactions->removeFnb($transaction, $orderItem);

        return back()->with('success', 'Item berhasil dihapus.');
    }

    public function applyVoucher(Request $request, Transaction $transaction)
    {
        $this->authorizeOwner($transaction);
        $this->rejectExpired($transaction);

        $validated = $request->validate(['voucher_code' => 'required|string|max:50']);
        $discount = $this->transactions->applyVoucher($transaction, $validated['voucher_code'])->discount;

        return back()->with('success', 'Voucher berhasil diaplikasikan! Diskon: Rp '.number_format($discount, 0, ',', '.'));
    }

    public function removeVoucher(Transaction $transaction)
    {
        $this->authorizeOwner($transaction);

        $this->transactions->removeVoucher($transaction);

        return back()->with('success', 'Voucher berhasil dihapus.');
    }

    /**
     * Process payment via Xendit Invoice API or Cinevora Balance.
     */
    public function pay(Request $request, Transaction $transaction)
    {
        $this->authorizeOwner($transaction);

        if ($transaction->status !== 'pending') {
            return back()->with('error', 'Transaksi ini sudah diproses.');
        }

        $this->rejectExpired($transaction);

        $withBalance = $request->input('payment_method') === 'balance';

        if ($withBalance) {
            $this->transactions->closeInvoice($transaction);
        } elseif ($transaction->xendit_invoice_url) {
            return redirect()->route('checkout.paymentPending', $transaction);
        }

        if ($this->transactions->refreshTotal($transaction)) {
            return back()->with('error', 'Voucher sudah tidak berlaku. Total sudah diperbarui, silakan cek lagi sebelum membayar.');
        }

        if ($withBalance) {
            $this->transactions->payWithBalance($transaction);

            return redirect()->route('checkout.invoice', $transaction)->with('success', 'Pembayaran menggunakan Saldo Cinevora berhasil!');
        }

        return redirect()->away($this->transactions->createInvoice($transaction));
    }

    /**
     * Show payment pending page.
     */
    public function paymentPending(Transaction $transaction)
    {
        $this->authorizeOwner($transaction);

        if ($transaction->status === 'paid') {
            return redirect()->route('checkout.invoice', $transaction);
        }

        if ($transaction->status === 'cancelled') {
            return redirect()->route('home')->with('error', 'Transaksi ini sudah dibatalkan.');
        }

        $transaction->load(['tickets.schedule.movie', 'tickets.seat', 'tickets.schedule.studio.cinema']);

        return view('checkout.payment-pending', compact('transaction'));
    }

    /**
     * AJAX endpoint to check payment status.
     * Falls back to checking Xendit API directly if webhook was missed.
     */
    public function checkPaymentStatus(Transaction $transaction)
    {
        $this->authorizeOwner($transaction);

        if ($transaction->isExpired()) {
            $this->transactions->cancelUnlessPaid($transaction);
        } elseif ($transaction->status === 'pending' && $transaction->xendit_invoice_id
            && Cache::add("xendit-check:{$transaction->id}", true, 15)) {
            $this->transactions->syncFromXendit($transaction);
        }

        return response()->json(['status' => $transaction->refresh()->status]);
    }

    /**
     * Show invoice/e-ticket.
     */
    public function invoice(Transaction $transaction)
    {
        $this->authorizeOwner($transaction);

        // If not paid yet, redirect to pending page
        if ($transaction->status !== 'paid') {
            return redirect()->route($transaction->xendit_invoice_url ? 'checkout.paymentPending' : 'checkout.index', $transaction);
        }

        $transaction->load([
            'tickets.schedule.movie',
            'tickets.schedule.studio.cinema',
            'tickets.seat',
            'orderItems',
            'voucher',
            'cafeOrder.cinema',
        ]);

        return view('checkout.invoice', ['transaction' => $transaction, 'qr' => $this->ticketQr($transaction)]);
    }

    /**
     * Cancel a pending transaction (release seats and stock).
     */
    public function cancel(Transaction $transaction)
    {
        $this->authorizeOwner($transaction);

        if (! $this->transactions->cancelUnlessPaid($transaction)) {
            return $transaction->refresh()->status === 'paid'
                ? redirect()->route('checkout.invoice', $transaction)->with('error', 'Transaksi ini sudah dibayar, jadi tidak bisa dibatalkan.')
                : back()->with('error', 'Hanya transaksi pending yang bisa dibatalkan.');
        }

        return redirect()->route('home')->with('success', 'Transaksi berhasil dibatalkan.');
    }

    // === Private Helpers ===

    /**
     * The QR code as an image source. The ticket download crops inline SVG and
     * SVG without a size, so it is an <img> with explicit dimensions.
     */
    private function ticketQr(Transaction $transaction): string
    {
        $svg = (new QRCode(new QROptions([
            'outputType' => QROutputInterface::MARKUP_SVG,
            'outputBase64' => false,
            'svgAddXmlHeader' => false,
            'addQuietzone' => false,
            'drawLightModules' => false,
            'connectPaths' => true,
            'eccLevel' => EccLevel::M,
        ])))->render(json_encode([
            'code' => $transaction->booking_code,
            'invoice' => $transaction->invoice_number,
            'tickets' => $transaction->tickets->pluck('seat.code'),
        ]));

        return 'data:image/svg+xml;base64,'.base64_encode(str_replace('<svg ', '<svg width="320" height="320" ', $svg));
    }

    private function authorizeOwner(Transaction $transaction): void
    {
        abort_if($transaction->user_id !== Auth::id(), 403, 'Anda tidak memiliki akses ke transaksi ini.');
    }

    /**
     * Close the transaction and leave the checkout when its ten minutes are up.
     */
    private function rejectExpired(Transaction $transaction): void
    {
        if (! $transaction->isExpired()) {
            return;
        }

        $this->transactions->cancelUnlessPaid($transaction);

        abort($transaction->refresh()->status === 'paid'
            ? redirect()->route('checkout.invoice', $transaction)
            : redirect()->route('home')->with('error', 'Transaksi telah kedaluwarsa (10 menit). Silakan booking ulang.'));
    }
}
