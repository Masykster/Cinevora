<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\Concerns\CreatesCinemaData;
use Tests\TestCase;

class AuthTest extends TestCase
{
    use CreatesCinemaData, RefreshDatabase;

    public function test_login_is_limited_per_account(): void
    {
        $user = $this->makeUser('user', ['password' => 'rahasia-123']);

        foreach (range(1, 5) as $_) {
            $this->post('/login', ['email' => $user->email, 'password' => 'salah']);
        }

        $this->post('/login', ['email' => $user->email, 'password' => 'rahasia-123']);
        $this->assertGuest();
    }

    public function test_admins_land_on_their_own_dashboard(): void
    {
        $cinema = $this->makeUser('cinema_admin', ['password' => 'rahasia-123']);
        $this->post('/login', ['email' => $cinema->email, 'password' => 'rahasia-123'])->assertRedirect('/admin');

        $this->post('/logout');

        $cafe = $this->makeUser('cafe_admin', ['password' => 'rahasia-123']);
        $this->post('/login', ['email' => $cafe->email, 'password' => 'rahasia-123'])->assertRedirect('/cafe');
    }

    public function test_changing_the_password_signs_out_other_sessions(): void
    {
        $user = $this->makeUser('user', ['password' => 'rahasia-123']);

        // This session stays signed in and remembers the new password hash.
        $this->actingAs($user)->get('/profile')->assertOk();
        $oldHash = session('password_hash_web');
        $this->put('/profile/password', ['current_password' => 'rahasia-123', 'password' => 'rahasia-456', 'password_confirmation' => 'rahasia-456'])
            ->assertSessionHasNoErrors();
        $this->get('/profile')->assertOk();

        // Another device still carries the old hash.
        $this->actingAs($user->fresh())->withSession(['password_hash_web' => $oldHash ?? 'hash-lama'])->get('/profile')->assertRedirect('/login');
    }

    public function test_top_up_is_limited(): void
    {
        $this->actingAs($user = $this->makeUser());

        foreach (range(1, 12) as $_) {
            $this->post('/profile/topup', ['amount' => 10000]);
        }

        $this->assertLessThanOrEqual(50000, (int) $user->fresh()->balance);
    }
}
