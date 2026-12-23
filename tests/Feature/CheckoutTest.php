<?php

namespace Tests\Feature;

use App\Models\OrderItem;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\Concerns\CreatesCinemaData;
use Tests\TestCase;

class CheckoutTest extends TestCase
{
    use CreatesCinemaData, RefreshDatabase;

    public function test_items_can_be_added_and_removed_while_pending(): void
    {
        $user = $this->makeUser();
        $transaction = $this->makeTransaction($user);
        $product = $this->makeProduct(['stock' => 5]);
        $this->actingAs($user);

        $this->post("/checkout/{$transaction->id}/fnb", ['items' => [['product_id' => $product->id, 'quantity' => 2]]])->assertSessionHas('success');
        $this->assertSame([90000, 3], [$transaction->fresh()->grand_total, $product->fresh()->stock]);

        $item = OrderItem::sole();
        $this->delete("/checkout/{$transaction->id}/fnb/{$item->id}")->assertSessionHas('success');
        $this->assertSame([40000, 5], [$transaction->fresh()->grand_total, $product->fresh()->stock]);
    }

    public function test_items_cannot_be_added_after_payment(): void
    {
        $user = $this->makeUser();
        $transaction = $this->makeTransaction($user, ['status' => 'paid', 'expires_at' => null]);

        $this->actingAs($user)->post("/checkout/{$transaction->id}/fnb", ['items' => [['product_id' => $this->makeProduct()->id, 'quantity' => 1]]]);

        $this->assertSame(0, OrderItem::count());
        $this->assertSame(40000, $transaction->fresh()->grand_total);
    }

    public function test_items_cannot_be_added_once_an_invoice_is_open(): void
    {
        $user = $this->makeUser();
        $transaction = $this->makeTransaction($user, ['xendit_invoice_id' => 'inv-1', 'xendit_invoice_url' => 'https://checkout-staging.xendit.co/web/inv-1']);

        $this->actingAs($user)->post("/checkout/{$transaction->id}/fnb", ['items' => [['product_id' => $this->makeProduct()->id, 'quantity' => 1]]]);

        $this->assertSame(0, OrderItem::count());
    }

    public function test_removing_items_from_a_cancelled_order_does_not_inflate_stock(): void
    {
        $user = $this->makeUser();
        $product = $this->makeProduct(['stock' => 5]);
        $transaction = $this->makeTransaction($user, ['status' => 'cancelled', 'expires_at' => null]);
        $item = $this->addItem($transaction, $product, 3);

        $this->actingAs($user)->delete("/checkout/{$transaction->id}/fnb/{$item->id}");

        $this->assertSame(5, $product->fresh()->stock);
    }

    public function test_voucher_cannot_change_after_payment(): void
    {
        $user = $this->makeUser();
        $voucher = $this->makeVoucher();
        $transaction = $this->makeTransaction($user, ['status' => 'paid', 'expires_at' => null, 'voucher_id' => $voucher->id, 'discount' => 10000, 'grand_total' => 30000]);
        $this->actingAs($user);

        $this->delete("/checkout/{$transaction->id}/voucher");
        $this->post("/checkout/{$transaction->id}/voucher", ['voucher_code' => $this->makeVoucher(['value' => 30000])->code]);

        $transaction->refresh();
        $this->assertSame([$voucher->id, 30000], [$transaction->voucher_id, $transaction->grand_total]);
    }

    public function test_voucher_is_dropped_when_its_minimum_is_no_longer_met(): void
    {
        $user = $this->makeUser();
        $transaction = $this->makeTransaction($user);
        $item = $this->addItem($transaction, $this->makeProduct(['price' => 100000]));
        $voucher = $this->makeVoucher(['min_purchase' => 100000]);
        $this->actingAs($user);

        $this->post("/checkout/{$transaction->id}/voucher", ['voucher_code' => strtolower($voucher->code)])->assertSessionHas('success');
        $this->assertSame(130000, $transaction->fresh()->grand_total);

        $this->delete("/checkout/{$transaction->id}/fnb/{$item->id}");
        $this->assertSame([40000, 0, null], [$transaction->fresh()->grand_total, $transaction->fresh()->discount, $transaction->fresh()->voucher_id]);
    }

    public function test_a_voucher_cannot_be_used_on_two_open_orders(): void
    {
        $user = $this->makeUser();
        $voucher = $this->makeVoucher();
        $first = $this->makeTransaction($user);
        $second = $this->makeTransaction($user);
        $this->actingAs($user);

        $this->post("/checkout/{$first->id}/voucher", ['voucher_code' => $voucher->code]);
        $this->post("/checkout/{$second->id}/voucher", ['voucher_code' => $voucher->code]);

        $this->assertSame([30000, 40000], [$first->fresh()->grand_total, $second->fresh()->grand_total]);
    }

    public function test_paying_with_balance_charges_once(): void
    {
        $user = $this->makeUser('user', ['balance' => 100000]);
        $transaction = $this->makeTransaction($user);
        $this->actingAs($user);

        $this->post("/checkout/{$transaction->id}/pay", ['payment_method' => 'balance'])->assertRedirect("/checkout/{$transaction->id}/invoice");
        $this->post("/checkout/{$transaction->id}/pay", ['payment_method' => 'balance']);

        $this->assertSame(60000, (int) $user->fresh()->balance);
        $this->assertSame('paid', $transaction->fresh()->status);
        $this->get("/checkout/{$transaction->id}/invoice")->assertOk()->assertSee($transaction->fresh()->booking_code);
    }

    public function test_balance_must_cover_the_total(): void
    {
        $user = $this->makeUser('user', ['balance' => 39999]);
        $transaction = $this->makeTransaction($user);

        $this->actingAs($user)->post("/checkout/{$transaction->id}/pay", ['payment_method' => 'balance'])->assertSessionHas('error');

        $this->assertSame([39999, 'pending'], [(int) $user->fresh()->balance, $transaction->fresh()->status]);
    }

    public function test_an_expired_order_gives_its_stock_back_exactly_once(): void
    {
        $user = $this->makeUser('user', ['balance' => 100000]);
        $product = $this->makeProduct(['stock' => 4]);
        $transaction = $this->makeTransaction($user, ['expires_at' => now()->subMinute()]);
        $this->addItem($transaction, $product, 2);
        $this->actingAs($user);

        $this->post("/checkout/{$transaction->id}/pay", ['payment_method' => 'balance']);
        $this->post("/checkout/{$transaction->id}/cancel");
        $this->artisan('reservations:clean');

        $this->assertSame([6, 'cancelled'], [$product->fresh()->stock, $transaction->fresh()->status]);
    }

    public function test_a_product_that_sells_out_is_not_unlimited(): void
    {
        $user = $this->makeUser();
        $product = $this->makeProduct(['stock' => 1]);
        $order = ['items' => [['product_id' => $product->id, 'quantity' => 1]]];
        $this->actingAs($user);

        $first = $this->makeTransaction($user);
        $this->post("/checkout/{$first->id}/fnb", $order)->assertSessionHas('success');
        $second = $this->makeTransaction($user);
        $this->post("/checkout/{$second->id}/fnb", $order)->assertSessionHas('error');

        $this->assertSame([1, 0], [OrderItem::count(), $product->fresh()->stock]);

        // Cancelling brings the last unit back.
        $this->post("/checkout/{$first->id}/cancel");
        $this->assertSame(1, $product->fresh()->stock);
    }

    public function test_orders_are_private(): void
    {
        $transaction = $this->makeTransaction($this->makeUser());

        $this->actingAs($this->makeUser())->get("/checkout/{$transaction->id}")->assertForbidden();
    }
}
