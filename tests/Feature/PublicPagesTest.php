<?php

namespace Tests\Feature;

use App\Models\Promo;
use DOMDocument;
use DOMXPath;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\Concerns\CreatesCinemaData;
use Tests\TestCase;

class PublicPagesTest extends TestCase
{
    use CreatesCinemaData, RefreshDatabase;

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

    public function test_security_headers_are_sent(): void
    {
        $this->get('/login')
            ->assertHeader('X-Content-Type-Options', 'nosniff')
            ->assertHeader('X-Frame-Options', 'SAMEORIGIN')
            ->assertHeader('Referrer-Policy', 'strict-origin-when-cross-origin');
    }
}
