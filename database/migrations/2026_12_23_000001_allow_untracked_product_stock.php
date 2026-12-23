<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Zero used to mean "unlimited", so a product that sold its last unit became
     * unlimited. From now on null is unlimited and zero is sold out.
     */
    public function up(): void
    {
        Schema::table('products', function (Blueprint $table) {
            $table->integer('stock')->nullable()->default(null)->change();
        });

        DB::table('products')->where('stock', 0)->update(['stock' => null]);
    }

    public function down(): void
    {
        DB::table('products')->whereNull('stock')->update(['stock' => 0]);

        Schema::table('products', function (Blueprint $table) {
            $table->integer('stock')->default(0)->change();
        });
    }
};
