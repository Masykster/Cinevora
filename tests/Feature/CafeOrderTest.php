<?php

namespace Tests\Feature;

use App\Models\CafeOrder;
use App\Models\Cinema;
use App\Models\Transaction;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\Concerns\CreatesCinemaData;
use Tests\TestCase;

class CafeOrderTest extends TestCase
{
    use CreatesCinemaData, RefreshDatabase;

    private function order(int $quantity = 1, array $product = []): Transaction
    {
        $cinema = Cinema::create(['name' => 'Cinevora Kafe', 'city' => 'Jakarta', 'address' => 'Jl. Uji', 'is_active' => true]);
        $this->actingAs($this->makeUser('user', ['balance' => 1000000]))
            ->postJson('/cafe-menu/checkout', ['cinema_id' => $cinema->id, 'items' => [['product_id' => $this->makeProduct($product)->id, 'quantity' => $quantity]]])
            ->assertOk();

        return Transaction::latest('id')->first();
    }

    public function test_only_paid_orders_reach_the_kitchen(): void
    {
        $transaction = $this->order(2);
        $customer = auth()->user();
        $cafeAdmin = $this->makeUser('cafe_admin');

        $this->actingAs($cafeAdmin)->get('/cafe')->assertOk()->assertDontSee($transaction->invoice_number);
        $this->post("/cafe/orders/{$transaction->cafeOrder->id}/advance");
        $this->assertSame('pending', $transaction->cafeOrder->fresh()->status);

        $this->actingAs($customer)->post("/checkout/{$transaction->id}/pay", ['payment_method' => 'balance']);

        $this->actingAs($cafeAdmin)->get('/cafe')->assertOk()->assertSee($transaction->invoice_number);
        $this->post("/cafe/orders/{$transaction->cafeOrder->id}/advance");
        $this->assertSame('preparing', $transaction->cafeOrder->fresh()->status);
        $this->assertSame(1, CafeOrder::count());
    }

    public function test_the_customer_gets_one_notification_per_step(): void
    {
        $transaction = $this->order();
        $customer = auth()->user();
        $this->post("/checkout/{$transaction->id}/pay", ['payment_method' => 'balance']);

        $this->actingAs($this->makeUser('cafe_admin'))->post("/cafe/orders/{$transaction->cafeOrder->id}/advance");

        $this->assertSame(1, $customer->notifications()->count());
    }

    public function test_stock_is_checked(): void
    {
        $cinema = Cinema::create(['name' => 'Cinevora Kafe', 'city' => 'Jakarta', 'address' => 'Jl. Uji', 'is_active' => true]);
        $product = $this->makeProduct(['stock' => 2]);

        $this->actingAs($this->makeUser())
            ->postJson('/cafe-menu/checkout', ['cinema_id' => $cinema->id, 'items' => [['product_id' => $product->id, 'quantity' => 3]]])
            ->assertUnprocessable();

        $this->assertSame([0, 2], [Transaction::count(), $product->fresh()->stock]);
    }
}
