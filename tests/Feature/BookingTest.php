<?php

namespace Tests\Feature;

use App\Models\Ticket;
use App\Models\Transaction;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\Concerns\CreatesCinemaData;
use Tests\TestCase;

class BookingTest extends TestCase
{
    use CreatesCinemaData, RefreshDatabase;

    public function test_seats_can_be_booked(): void
    {
        $schedule = $this->makeSchedule();
        $seats = $schedule->studio->seats()->limit(2)->pluck('id')->all();

        $response = $this->actingAs($this->makeUser())->post("/booking/{$schedule->id}/process", ['seat_ids' => $seats]);

        $transaction = Transaction::sole();
        $response->assertRedirect("/checkout/{$transaction->id}");
        $this->assertSame([80000, 'pending'], [$transaction->grand_total, $transaction->status]);
        $this->assertEqualsCanonicalizing($seats, $transaction->tickets()->pluck('seat_id')->all());
    }

    public function test_seat_must_belong_to_the_studio(): void
    {
        $schedule = $this->makeSchedule();
        $foreignSeat = $this->makeSchedule()->studio->seats()->value('id');

        $this->actingAs($this->makeUser())->post("/booking/{$schedule->id}/process", ['seat_ids' => [$foreignSeat]]);

        $this->assertSame(0, Ticket::count());
    }

    public function test_inactive_and_repeated_seats_are_rejected(): void
    {
        $schedule = $this->makeSchedule();
        [$a, $b] = $schedule->studio->seats()->limit(2)->get()->all();
        $b->update(['is_active' => false]);
        $this->actingAs($this->makeUser());

        $this->post("/booking/{$schedule->id}/process", ['seat_ids' => [$b->id]]);
        $this->post("/booking/{$schedule->id}/process", ['seat_ids' => [$a->id, $a->id]]);

        $this->assertSame(0, Ticket::count());
    }

    public function test_held_seats_are_refused_and_expired_ones_are_free_again(): void
    {
        $schedule = $this->makeSchedule();
        $holder = $this->makeTransaction($this->makeUser(), [], $schedule);
        $seat = $holder->tickets()->value('seat_id');
        $this->actingAs($this->makeUser());

        $this->post("/booking/{$schedule->id}/process", ['seat_ids' => [$seat]])->assertSessionHas('error');
        $this->assertSame([$seat], $schedule->getBookedSeatIds());

        $holder->update(['expires_at' => now()->subMinute()]);
        $this->assertSame([], $schedule->getBookedSeatIds());
        $this->get("/booking/{$schedule->id}/seats")->assertOk()->assertViewHas('bookedSeatIds', []);

        $this->post("/booking/{$schedule->id}/process", ['seat_ids' => [$seat]])->assertSessionMissing('error');
        $this->assertSame(2, Ticket::where('seat_id', $seat)->count());
    }
}
