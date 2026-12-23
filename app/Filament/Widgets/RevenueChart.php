<?php

namespace App\Filament\Widgets;

use App\Models\Transaction;
use Filament\Widgets\ChartWidget;

class RevenueChart extends ChartWidget
{
    protected ?string $heading = 'Grafik Pendapatan Tahun Ini';

    // Filament refreshes widgets every five seconds unless told not to.
    protected ?string $pollingInterval = null;

    public static function canView(): bool
    {
        return auth()->user()?->isCinemaAdmin() ?? false;
    }

    protected function getData(): array
    {
        $currentYear = now()->year;

        $totals = Transaction::paid()
            ->whereBetween('paid_at', [now()->startOfYear(), now()->endOfYear()])
            ->selectRaw('MONTH(paid_at) as month, SUM(grand_total) as total')
            ->groupBy('month')
            ->pluck('total', 'month');

        $data = array_map(fn (int $month) => (int) ($totals[$month] ?? 0), range(1, 12));

        return [
            'datasets' => [
                [
                    'label' => 'Pendapatan Bulanan (' . $currentYear . ')',
                    'data' => $data,
                    'borderColor' => '#3b82f6', // Tailwind blue color
                ],
            ],
            'labels' => ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'],
        ];
    }

    protected function getType(): string
    {
        return 'line';
    }
}
