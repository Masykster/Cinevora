<?php

namespace App\Exceptions;

use Illuminate\Http\JsonResponse;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use RuntimeException;

/**
 * A booking or payment problem whose message is meant for the customer.
 *
 * Anything else that goes wrong stays an ordinary exception, so SQL and API
 * details end up in the log instead of on the page.
 */
class CheckoutException extends RuntimeException
{
    public function report(): void
    {
        // Expected outcome, nothing to log.
    }

    public function render(Request $request): JsonResponse|RedirectResponse
    {
        return $request->expectsJson()
            ? response()->json(['success' => false, 'message' => $this->getMessage()], 422)
            : back()->with('error', $this->getMessage());
    }
}
