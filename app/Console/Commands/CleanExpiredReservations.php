<?php

namespace App\Console\Commands;

use App\Services\TransactionService;
use Illuminate\Console\Command;

class CleanExpiredReservations extends Command
{
    protected $signature = 'reservations:clean';
    protected $description = 'Cancel expired pending transactions and release their seats/stock.';

    public function handle(TransactionService $transactions): void
    {
        $this->info("Cleaned {$transactions->cancelExpired(500)} expired reservation(s).");
    }
}
