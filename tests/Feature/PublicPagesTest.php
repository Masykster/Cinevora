<?php

namespace Tests\Feature;

use App\Models\Promo;
use App\Models\Schedule;
use DOMDocument;
use DOMXPath;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\DB;
use Tests\Concerns\CreatesCinemaData;
use Tests\TestCase;

class PublicPagesTest extends TestCase
{
    use CreatesCinemaData, RefreshDatabase;

    private function countQueries(string $uri): int
    {
        DB::flushQueryLog();
        DB::enableQueryLog();
        $this->get($uri)->assertOk();
        DB::disableQueryLog();

        return count(DB::getQueryLog());
    }

    public function test_public_pages_render(): void
    {
        $schedule = $this->makeSchedule();
        $this->makeProduct();
        Promo::create(['title' => 'Promo', 'image_path' => 'https://image.tmdb.org/t/p/w780/x.jpg', 'is_active' => true]);

        foreach (['/', '/movies', '/movies?status=coming_soon', '/movies?search=film', "/movies/{$schedule->movie_id}", '/cinemas', '/cafe-menu', '/login', '/register', '/up'] as $uri) {
            $this->get($uri)->assertOk();
        }

        $this->get("/movies/{$schedule->movie_id}")->assertSee('19:00');
    }

    public function test_odd_filter_values_do_not_break_the_movie_list(): void
    {
        foreach (['/movies?status[]=x', '/movies?genre[]=x', '/movies?search[]=x', '/movies?status=entah'] as $uri) {
            $this->assertLessThan(500, $this->get($uri)->status(), $uri);
        }
    }

    public function test_admin_supplied_text_cannot_run_as_script(): void
    {
        $payload = "');alert(1);//";
        $schedule = $this->makeSchedule(movie: ['trailer_url' => "https://youtu.be/abc{$payload}"], cinema: ['city' => "Jakarta{$payload}"]);
        $product = $this->makeProduct(['name' => "<img src=x onerror=alert(1)>{$payload}"]);
        $product->category->update(['icon' => "x{$payload}"]);

        foreach (['/', '/movies', "/movies/{$schedule->movie_id}", '/cafe-menu'] as $uri) {
            $dom = new DOMDocument;
            @$dom->loadHTML('<?xml encoding="utf-8"?>'.$this->get($uri)->assertOk()->getContent());

            foreach ((new DOMXPath($dom))->query('//@*[starts-with(name(), "on")]') as $handler) {
                $this->assertStringNotContainsString('alert(1)', $handler->value, "{$uri} {$handler->nodeName}");
            }
        }
    }

    public function test_schedules_close_five_minutes_before_the_show(): void
    {
        $this->travelTo(now()->setTime(12, 0));
        $schedule = $this->makeSchedule();
        $ids = [];

        foreach (['yesterday' => [-1, '23:00:00'], 'started' => [0, '12:04:59'], 'open' => [0, '12:05:00'], 'tomorrow' => [1, '00:01:00']] as $key => [$days, $time]) {
            // Written directly because MySQL keeps a bare date while SQLite would store the casted timestamp.
            $ids[$key] = DB::table('schedules')->insertGetId([
                'movie_id' => $schedule->movie_id, 'studio_id' => $schedule->studio_id, 'price_weekday' => 1, 'price_weekend' => 1,
                'show_date' => now()->addDays($days)->toDateString(), 'show_time' => $time, 'is_active' => true,
            ]);
        }

        $this->assertSame([$schedule->id, $ids['open'], $ids['tomorrow']], Schedule::bookable()->orderBy('id')->pluck('id')->all());
        $this->assertSame([$ids['yesterday'], $ids['started']], Schedule::closed()->orderBy('id')->pluck('id')->all());
    }

    public function test_profile_queries_do_not_grow_with_history(): void
    {
        $this->actingAs($user = $this->makeUser());
        $this->makeTransaction($user, ['status' => 'paid', 'expires_at' => null]);
        $small = $this->countQueries('/profile');

        foreach (range(1, 6) as $_) {
            $this->makeTransaction($user, ['status' => 'paid', 'expires_at' => null]);
        }

        $this->assertSame($small, $this->countQueries('/profile'));
    }

    public function test_public_pages_stay_within_their_query_budget(): void
    {
        $schedule = $this->makeSchedule();

        $this->assertLessThanOrEqual(4, $this->countQueries('/'));
        $this->assertLessThanOrEqual(3, $this->countQueries('/movies'));
        $this->assertLessThanOrEqual(5, $this->countQueries("/movies/{$schedule->movie_id}"));
    }

    public function test_security_headers_are_sent(): void
    {
        $this->get('/login')
            ->assertHeader('X-Content-Type-Options', 'nosniff')
            ->assertHeader('X-Frame-Options', 'SAMEORIGIN')
            ->assertHeader('Referrer-Policy', 'strict-origin-when-cross-origin');
    }
}
