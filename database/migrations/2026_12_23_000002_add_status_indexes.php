<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('transactions', function (Blueprint $table) {
            $table->index(['status', 'expires_at']); // releasing expired orders
            $table->index(['status', 'paid_at']);    // revenue chart
        });

        Schema::table('cafe_orders', function (Blueprint $table) {
            $table->index(['status', 'created_at']); // kitchen queue
        });
    }

    public function down(): void
    {
        Schema::table('transactions', function (Blueprint $table) {
            $table->dropIndex(['status', 'expires_at']);
            $table->dropIndex(['status', 'paid_at']);
        });

        Schema::table('cafe_orders', function (Blueprint $table) {
            $table->dropIndex(['status', 'created_at']);
        });
    }
};
