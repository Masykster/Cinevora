<?php

namespace App\Http\Controllers;

use App\Models\CafeOrder;
use App\Models\Transaction;
use App\Services\TransactionService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;

class CafeCartController extends Controller
{
    /**
     * Process standalone cafe checkout.
     */
    public function checkout(Request $request, TransactionService $transactions)
    {
        $validated = $request->validate([
            'cinema_id' => ['required', 'integer', Rule::exists('cinemas', 'id')->whereNull('deleted_at')],
            'items' => 'required|array|min:1|max:50',
            'items.*.product_id' => 'required|integer|exists:products,id',
            'items.*.quantity' => 'required|integer|min:1|max:10',
        ]);

        $transactions->cancelExpired();

        $transaction = DB::transaction(function () use ($validated, $transactions) {
            $transaction = Transaction::create([
                'user_id' => Auth::id(),
                'invoice_number' => Transaction::generateInvoiceNumber(),
                'total' => 0,
                'discount' => 0,
                'grand_total' => 0,
                'status' => 'pending',
                'expires_at' => now()->addMinutes(10),
            ]);

            $transactions->addItems($transaction, $validated['items']);

            // Remembers the pickup location; the kitchen only sees it once the order is paid.
            CafeOrder::create([
                'transaction_id' => $transaction->id,
                'cinema_id' => $validated['cinema_id'],
                'status' => 'pending',
            ]);

            return $transaction;
        });

        return response()->json([
            'success' => true,
            'redirect_url' => route('checkout.index', $transaction),
        ]);
    }
}
