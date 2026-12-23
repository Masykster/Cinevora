<?php

namespace App\Http\Controllers\Cafe;

use App\Events\CafeOrderStatusChanged;
use App\Exceptions\CheckoutException;
use App\Http\Controllers\Controller;
use App\Models\CafeOrder;
use Illuminate\Http\Request;

class OrderController extends Controller
{
    private const STATUSES = ['pending', 'preparing', 'ready', 'completed'];

    public function index(Request $request)
    {
        $status = in_array($request->query('status'), self::STATUSES, true) ? $request->query('status') : 'all';

        $orders = CafeOrder::paid()
            ->with(['transaction.user', 'transaction.orderItems.product'])
            ->when($status !== 'all', fn ($q) => $q->where('status', $status))
            ->orderBy('created_at', 'desc')
            ->paginate(20);

        // Counts for tabs
        $counts = CafeOrder::paid()->selectRaw('status, count(*) as total')->groupBy('status')->pluck('total', 'status');
        $counts['all'] = $counts->sum();

        return view('cafe.dashboard', compact('orders', 'status', 'counts'));
    }

    /**
     * Advance order to next status.
     */
    public function advanceStatus(CafeOrder $cafeOrder)
    {
        if ($cafeOrder->transaction->status !== 'paid') {
            throw new CheckoutException('Pesanan ini belum dibayar.');
        }

        $cafeOrder->advanceStatus();

        // Broadcast event for real-time notification / DB notification
        CafeOrderStatusChanged::dispatch($cafeOrder);

        return back()->with('success', "Pesanan #{$cafeOrder->transaction->invoice_number} status diubah ke: {$cafeOrder->status_badge}");
    }
}
