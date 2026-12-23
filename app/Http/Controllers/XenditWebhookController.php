<?php

namespace App\Http\Controllers;

use App\Models\Transaction;
use App\Services\TransactionService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;

class XenditWebhookController extends Controller
{
    /**
     * Handle Xendit invoice webhook callback.
     */
    public function handle(Request $request, TransactionService $transactions)
    {
        $expectedToken = (string) config('services.xendit.webhook_token');

        // Without a configured token nobody can be verified, so nobody gets in.
        if ($expectedToken === '' || ! hash_equals($expectedToken, (string) $request->header('x-callback-token'))) {
            Log::warning('Xendit webhook: callback token missing or invalid');

            return response()->json(['error' => 'Invalid token'], 403);
        }

        $externalId = $request->string('external_id')->value();
        $status = $request->string('status')->value();

        Log::info('Xendit webhook received', ['external_id' => $externalId, 'status' => $status]);

        if (! in_array($status, TransactionService::PAID_STATUSES, true)) {
            return response()->json(['message' => 'Noted']);
        }

        $transaction = Transaction::where('invoice_number', $externalId)->first();

        if (! $transaction) {
            Log::error('Xendit webhook: transaction not found', ['external_id' => $externalId]);

            return response()->json(['error' => 'Transaction not found'], 404);
        }

        $paid = $transactions->markAsPaid(
            $transaction,
            $request->string('payment_method', 'Xendit')->value(),
            $request->integer('paid_amount') ?: $request->integer('amount'),
        );

        return response()->json(['message' => $paid ? 'Success' : 'Needs manual review']);
    }
}
