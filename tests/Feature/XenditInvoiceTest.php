<?php

namespace Tests\Feature;

use Exception;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Mockery\MockInterface;
use Tests\Concerns\CreatesCinemaData;
use Tests\TestCase;
use Xendit\Invoice\CreateInvoiceRequest;
use Xendit\Invoice\Invoice;
use Xendit\Invoice\InvoiceApi;

class XenditInvoiceTest extends TestCase
{
    use CreatesCinemaData, RefreshDatabase;

    private const URL = 'https://checkout-staging.xendit.co/web/inv-1';

    private const OPEN = ['xendit_invoice_id' => 'inv-1', 'xendit_invoice_url' => self::URL];

    private function xendit(callable $expectations): void
    {
        $this->mock(InvoiceApi::class, fn (MockInterface $mock) => $expectations($mock));
    }

    public function test_the_invoice_expires_with_the_seats_and_is_created_once(): void
    {
        $user = $this->makeUser();
        $transaction = $this->makeTransaction($user, ['expires_at' => now()->addMinutes(4)]);
        $this->xendit(fn ($mock) => $mock->shouldReceive('createInvoice')->once()
            ->withArgs(fn (CreateInvoiceRequest $r) => $r->getAmount() == 40000 && $r->getInvoiceDuration() <= 240 && $r->getInvoiceDuration() > 200)
            ->andReturn(new Invoice(['id' => 'inv-1', 'invoice_url' => self::URL])));
        $this->actingAs($user);

        $this->post("/checkout/{$transaction->id}/pay", ['payment_method' => 'xendit'])->assertRedirect(self::URL);
        $this->post("/checkout/{$transaction->id}/pay", ['payment_method' => 'xendit'])->assertRedirect("/checkout/{$transaction->id}/payment-pending");

        $this->assertSame('inv-1', $transaction->fresh()->xendit_invoice_id);
    }

    public function test_api_errors_are_not_shown_to_the_customer(): void
    {
        $user = $this->makeUser();
        $transaction = $this->makeTransaction($user);
        $this->xendit(fn ($mock) => $mock->shouldReceive('createInvoice')->andThrow(new Exception('secret detail')));

        $this->actingAs($user)->post("/checkout/{$transaction->id}/pay")->assertSessionHas('error', fn (string $message) => ! str_contains($message, 'secret'));
        $this->assertNull($transaction->fresh()->xendit_invoice_id);
    }

    public function test_switching_to_balance_closes_the_invoice_first(): void
    {
        $user = $this->makeUser('user', ['balance' => 100000]);
        $transaction = $this->makeTransaction($user, self::OPEN);
        $this->actingAs($user);

        $this->xendit(fn ($mock) => $mock->shouldReceive('expireInvoice')->twice()->with('inv-1')
            ->andReturnUsing(fn () => throw new Exception('already paid'), fn () => new Invoice));

        $this->post("/checkout/{$transaction->id}/pay", ['payment_method' => 'balance'])->assertSessionHas('error');
        $this->assertSame(100000, (int) $user->fresh()->balance);

        $this->post("/checkout/{$transaction->id}/pay", ['payment_method' => 'balance']);
        $this->assertSame([60000, 'paid'], [(int) $user->fresh()->balance, $transaction->fresh()->status]);
    }

    public function test_polling_picks_up_a_missed_webhook_without_flooding_xendit(): void
    {
        $user = $this->makeUser();
        $transaction = $this->makeTransaction($user, self::OPEN);
        $this->actingAs($user);

        $this->xendit(fn ($mock) => $mock->shouldReceive('getInvoiceById')->twice()->andReturn(
            new Invoice(['status' => 'PENDING', 'amount' => 40000]),
            new Invoice(['status' => 'PAID', 'amount' => 40000, 'payment_method' => 'QR_CODE']),
        ));

        foreach (range(1, 3) as $_) {
            $this->getJson("/checkout/{$transaction->id}/check-status")->assertExactJson(['status' => 'pending']);
        }

        $this->travel(16)->seconds();
        $this->getJson("/checkout/{$transaction->id}/check-status")->assertExactJson(['status' => 'paid']);
        $this->assertSame('QR_CODE', $transaction->fresh()->payment_method);
    }

    public function test_time_running_out_checks_for_a_last_second_payment(): void
    {
        $user = $this->makeUser();
        $this->actingAs($user);
        $paid = $this->makeTransaction($user, [...self::OPEN, 'expires_at' => now()->subSecond()]);
        $unpaid = $this->makeTransaction($user, [...self::OPEN, 'xendit_invoice_id' => 'inv-2', 'expires_at' => now()->subSecond()]);

        $this->xendit(function ($mock) {
            $mock->shouldReceive('getInvoiceById')->with('inv-1')->andReturn(new Invoice(['status' => 'PAID', 'amount' => 40000, 'payment_method' => 'QR_CODE']));
            $mock->shouldReceive('getInvoiceById')->with('inv-2')->andReturn(new Invoice(['status' => 'EXPIRED', 'amount' => 40000]));
        });

        $this->get("/checkout/{$paid->id}")->assertRedirect("/checkout/{$paid->id}/invoice");
        $this->get("/checkout/{$unpaid->id}")->assertRedirect('/');
        $this->assertSame(['paid', 'cancelled'], [$paid->fresh()->status, $unpaid->fresh()->status]);
    }

    public function test_cancelling_closes_the_open_invoice(): void
    {
        $user = $this->makeUser();
        $transaction = $this->makeTransaction($user, self::OPEN);
        $this->xendit(function ($mock) {
            $mock->shouldReceive('getInvoiceById')->once()->andReturn(new Invoice(['status' => 'PENDING', 'amount' => 40000]));
            $mock->shouldReceive('expireInvoice')->once()->with('inv-1')->andReturn(new Invoice);
        });

        $this->actingAs($user)->post("/checkout/{$transaction->id}/cancel")->assertRedirect('/');
        $this->assertSame('cancelled', $transaction->fresh()->status);
        $this->get("/checkout/{$transaction->id}/payment-pending")->assertRedirect('/');
    }

    public function test_an_order_that_was_just_paid_cannot_be_cancelled(): void
    {
        $user = $this->makeUser();
        $transaction = $this->makeTransaction($user, self::OPEN);
        $this->xendit(fn ($mock) => $mock->shouldReceive('getInvoiceById')->once()->andReturn(new Invoice(['status' => 'PAID', 'amount' => 40000, 'payment_method' => 'QR_CODE'])));

        $this->actingAs($user)->post("/checkout/{$transaction->id}/cancel")->assertRedirect("/checkout/{$transaction->id}/invoice");
        $this->assertSame('paid', $transaction->fresh()->status);
    }
}
