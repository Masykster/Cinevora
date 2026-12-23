<?php

namespace Tests\Concerns;

use App\Models\Category;
use App\Models\Cinema;
use App\Models\Movie;
use App\Models\OrderItem;
use App\Models\Product;
use App\Models\Schedule;
use App\Models\Studio;
use App\Models\Ticket;
use App\Models\Transaction;
use App\Models\User;
use App\Models\Voucher;

trait CreatesCinemaData
{
    private int $sequence = 0;

    protected function makeUser(string $role = 'user', array $attributes = []): User
    {
        return User::factory()->create(['role' => $role, 'balance' => 0, ...$attributes]);
    }

    protected function makeSchedule(array $attributes = [], array $movie = [], array $cinema = []): Schedule
    {
        $n = ++$this->sequence;

        $cinema = Cinema::create(['name' => "Cinevora {$n}", 'city' => 'Jakarta', 'address' => 'Jl. Uji', 'is_active' => true, ...$cinema]);
        $studio = Studio::create(['cinema_id' => $cinema->id, 'name' => "Studio {$n}", 'type' => 'regular', 'rows' => 3, 'cols' => 4, 'is_active' => true]);
        $movie = Movie::create([
            'title' => "Film {$n}", 'synopsis' => 'Sinopsis', 'genre' => 'Drama', 'director' => 'Sutradara', 'duration' => 100,
            'rating' => 7.5, 'release_date' => now()->subWeek()->toDateString(), 'status' => 'now_playing', 'age_rating' => 'SU', ...$movie,
        ]);

        return Schedule::create([
            'movie_id' => $movie->id, 'studio_id' => $studio->id, 'show_date' => now()->addDays(2)->toDateString(), 'show_time' => '19:00:00',
            'price_weekday' => 40000, 'price_weekend' => 40000, 'is_active' => true, ...$attributes,
        ]);
    }

    protected function makeProduct(array $attributes = []): Product
    {
        $category = Category::firstOrCreate(['slug' => 'snack'], ['name' => 'Snack', 'icon' => '🍿', 'is_active' => true]);

        return Product::create(['category_id' => $category->id, 'name' => 'Popcorn '.++$this->sequence, 'price' => 25000, 'is_available' => true, ...$attributes]);
    }

    protected function makeVoucher(array $attributes = []): Voucher
    {
        return Voucher::create([
            'code' => 'UJI'.++$this->sequence, 'type' => 'fixed', 'value' => 10000, 'target' => 'all', 'quota' => 100, 'used_count' => 0, 'min_purchase' => 0,
            'valid_from' => now()->subDay()->toDateString(), 'valid_until' => now()->addWeek()->toDateString(), 'is_active' => true, ...$attributes,
        ]);
    }

    /** A ticket transaction, pending with ten minutes left unless told otherwise. */
    protected function makeTransaction(User $user, array $attributes = [], ?Schedule $schedule = null, int $seats = 1): Transaction
    {
        $schedule ??= $this->makeSchedule();
        $total = 40000 * $seats;

        $transaction = Transaction::create([
            'user_id' => $user->id, 'invoice_number' => 'INV-UJI-'.++$this->sequence, 'total' => $total, 'discount' => 0, 'grand_total' => $total,
            'status' => 'pending', 'expires_at' => now()->addMinutes(10), ...$attributes,
        ]);

        foreach ($schedule->studio->seats()->orderBy('id')->limit($seats)->get() as $seat) {
            Ticket::create(['transaction_id' => $transaction->id, 'schedule_id' => $schedule->id, 'seat_id' => $seat->id, 'price' => 40000, 'barcode' => Ticket::generateBarcode()]);
        }

        return $transaction;
    }

    protected function addItem(Transaction $transaction, Product $product, int $quantity = 1): OrderItem
    {
        $subtotal = $product->price * $quantity;
        $transaction->update(['total' => $transaction->total + $subtotal, 'grand_total' => $transaction->grand_total + $subtotal]);

        return OrderItem::create(['transaction_id' => $transaction->id, 'product_id' => $product->id, 'quantity' => $quantity, 'price' => $product->price, 'subtotal' => $subtotal]);
    }
}
