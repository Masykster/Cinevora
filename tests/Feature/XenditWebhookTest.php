<?php

namespace Tests\Feature;

use App\Models\CafeOrder;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Testing\TestResponse;
use Tests\Concerns\CreatesCinemaData;
use Tests\TestCase;

class XenditWebhookTest extends TestCase
{
    use CreatesCinemaData, RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();

        config(['services.xendit.webhook_token' => 'token-uji']);
    }

    private function sendCallback(string $invoice, int $amount, string $status = 'PAID', ?string $token = 'token-uji'): TestResponse
    {
        return $this->postJson('/xendit/webhook', ['external_id' => $invoice, 'status' => $status, 'amount' => $amount, 'paid_amount' => $amount, 'payment_method' => 'QRIS'], array_filter(['x-callback-token' => $token]));
    }

    public function test_it_refuses_everyone_when_the_token_is_not_configured(): void
    {
        config(['services.xendit.webhook_token' => null]);
        $transaction = $this->makeTransaction($this->makeUser());

        $this->sendCallback($transaction->invoice_number, 40000, token: null)->assertForbidden();
        $this->assertSame('pending', $transaction->fresh()->status);
    }

    public function test_it_refuses_a_wrong_token(): void
    {
        $transaction = $this->makeTransaction($this->makeUser());

        $this->sendCallback($transaction->invoice_number, 40000, token: 'salah')->assertForbidden();
        $this->assertSame('pending', $transaction->fresh()->status);
    }

    public function test_it_marks_the_transaction_paid_only_once(): void
    {
        $voucher = $this->makeVoucher();
        $transaction = $this->makeTransaction($this->makeUser(), ['voucher_id' => $voucher->id]);
        $this->addItem($transaction, $this->makeProduct());

        $this->sendCallback($transaction->invoice_number, 65000)->assertOk();
        $code = $transaction->fresh()->booking_code;
        $this->sendCallback($transaction->invoice_number, 65000, 'SETTLED')->assertOk();

        $transaction->refresh();
        $this->assertSame(['paid', 'QRIS', $code], [$transaction->status, $transaction->payment_method, $transaction->booking_code]);
        $this->assertNotNull($code);
        $this->assertSame(1, $voucher->fresh()->used_count);
        $this->assertSame(1, CafeOrder::where('transaction_id', $transaction->id)->count());
    }

    public function test_settled_counts_as_paid(): void
    {
        $transaction = $this->makeTransaction($this->makeUser());

        $this->sendCallback($transaction->invoice_number, 40000, 'SETTLED')->assertOk();
        $this->assertSame('paid', $transaction->fresh()->status);
    }

    public function test_an_underpaid_invoice_does_not_release_the_order(): void
    {
        $transaction = $this->makeTransaction($this->makeUser());

        $this->sendCallback($transaction->invoice_number, 1000);
        $this->assertSame('pending', $transaction->fresh()->status);
    }

    public function test_a_late_payment_does_not_take_a_seat_sold_to_someone_else(): void
    {
        $schedule = $this->makeSchedule();
        $late = $this->makeTransaction($this->makeUser(), ['expires_at' => now()->subMinute()], $schedule);
        $this->makeTransaction($this->makeUser(), ['status' => 'paid', 'expires_at' => null], $schedule);

        $this->sendCallback($late->invoice_number, 40000);
        $this->assertNotSame('paid', $late->fresh()->status);
    }
}
