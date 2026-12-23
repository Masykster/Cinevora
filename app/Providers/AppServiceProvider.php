<?php

namespace App\Providers;

use App\Filesystem\SupabaseStorageAdapter;
use App\Models\Category;
use App\Models\Cinema;
use App\Models\Movie;
use App\Models\Product;
use App\Models\Promo;
use App\Models\Schedule;
use App\Models\Studio;
use App\Models\User;
use App\Models\Voucher;
use App\Policies\CafePolicy;
use App\Policies\CinemaAdminPolicy;
use GuzzleHttp\Client;
use Illuminate\Cache\RateLimiting\Limit;
use Illuminate\Filesystem\FilesystemAdapter;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;
use Illuminate\Support\Facades\RateLimiter;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\URL;
use Illuminate\Support\Facades\View;
use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Str;
use League\Flysystem\Filesystem;
use Xendit\Configuration;
use Xendit\Invoice\InvoiceApi;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        $this->app->singleton(InvoiceApi::class, function () {
            Configuration::setXenditKey((string) config('services.xendit.secret_key'));

            return new InvoiceApi(new Client(['connect_timeout' => 5, 'timeout' => 10]));
        });
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        // Force HTTPS in production
        if ($this->app->environment('production')) {
            URL::forceScheme('https');
        }

        // Who may manage what in the admin panel
        foreach ([User::class, Movie::class, Cinema::class, Studio::class, Schedule::class, Voucher::class, Promo::class] as $model) {
            Gate::policy($model, CinemaAdminPolicy::class);
        }
        foreach ([Category::class, Product::class] as $model) {
            Gate::policy($model, CafePolicy::class);
        }

        RateLimiter::for('login', fn (Request $request) => Limit::perMinute(5)
            ->by(Str::lower($request->string('email')->value()).'|'.$request->ip())
            ->response(fn (Request $request, array $headers) => back()
                ->withErrors(['email' => "Terlalu banyak percobaan. Coba lagi dalam {$headers['Retry-After']} detik."])
                ->onlyInput('email')));

        // Share available cities for the navbar city selector
        View::composer('layouts.app', function ($view) {
            $view->with('navCities', Cinema::distinct()->orderBy('city')->pluck('city'));
        });

        // Register custom Supabase Storage driver
        Storage::extend('supabase', function ($app, $config) {
            $adapter = new SupabaseStorageAdapter($config['endpoint'], $config['key'], $config['bucket']);

            return new FilesystemAdapter(new Filesystem($adapter), $adapter, $config);
        });
    }
}
