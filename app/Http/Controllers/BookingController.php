<?php

namespace App\Http\Controllers;

use App\Exceptions\CheckoutException;
use App\Models\Schedule;
use App\Models\Ticket;
use App\Models\Transaction;
use App\Services\TransactionService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;

class BookingController extends Controller
{
    public function selectSeats(Schedule $schedule)
    {
        if (!$schedule->is_bookable) {
            return redirect()->route('movies.show', $schedule->movie_id)
                ->with('error', 'Pemesanan tiket untuk jadwal ini sudah ditutup.');
        }

        $schedule->load(['movie', 'studio.cinema', 'studio.seats' => function ($q) {
            $q->where('is_active', true)->orderBy('row_label')->orderBy('seat_number');
        }]);

        $bookedSeatIds = $schedule->getBookedSeatIds();

        // Group seats by row
        $seatsByRow = $schedule->studio->seats->groupBy('row_label');

        return view('booking.seats', compact('schedule', 'seatsByRow', 'bookedSeatIds'));
    }

    /**
     * Process seat selection and create pending transaction with 10-minute expiry.
     */
    public function processBooking(Request $request, Schedule $schedule, TransactionService $transactions)
    {
        if (!$schedule->is_bookable) {
            return back()->with('error', 'Pemesanan tiket untuk jadwal ini sudah ditutup.');
        }

        $validated = $request->validate([
            'seat_ids' => 'required|array|min:1|max:8',
            'seat_ids.*' => [
                'integer',
                'distinct',
                Rule::exists('seats', 'id')->where('studio_id', $schedule->studio_id)->where('is_active', true),
            ],
        ], ['seat_ids.*' => 'Kursi yang dipilih tidak tersedia di studio ini.']);

        $transactions->cancelExpired();

        $transaction = DB::transaction(function () use ($schedule, $validated) {
            // Everyone booking this schedule queues here, so the check below stays true until commit.
            Schedule::lockForUpdate()->findOrFail($schedule->id);

            if (array_intersect($schedule->getBookedSeatIds(), $validated['seat_ids'])) {
                throw new CheckoutException('Beberapa kursi yang dipilih sudah dipesan. Silakan pilih kursi lain.');
            }

            $price = $schedule->price;
            $total = count($validated['seat_ids']) * $price;

            $transaction = Transaction::create([
                'user_id' => Auth::id(),
                'invoice_number' => Transaction::generateInvoiceNumber(),
                'total' => $total,
                'discount' => 0,
                'grand_total' => $total,
                'status' => 'pending',
                'expires_at' => now()->addMinutes(10),
            ]);

            foreach ($validated['seat_ids'] as $seatId) {
                Ticket::create([
                    'transaction_id' => $transaction->id,
                    'schedule_id' => $schedule->id,
                    'seat_id' => $seatId,
                    'price' => $price,
                    'barcode' => Ticket::generateBarcode(),
                ]);
            }

            return $transaction;
        });

        return redirect()->route('checkout.index', $transaction);
    }
}
