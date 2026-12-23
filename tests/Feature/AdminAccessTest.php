<?php

namespace Tests\Feature;

use App\Filament\Resources\Cafe\CategoryResource;
use App\Filament\Resources\Cafe\ProductResource;
use App\Filament\Resources\Users\UserResource;
use App\Filament\Widgets\ClosedSchedulesWidget;
use App\Filament\Widgets\NowPlayingWidget;
use App\Filament\Widgets\RevenueChart;
use App\Filament\Widgets\StatsOverview;
use Filament\Facades\Filament;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\Concerns\CreatesCinemaData;
use Tests\TestCase;

class AdminAccessTest extends TestCase
{
    use CreatesCinemaData, RefreshDatabase;

    private const CAFE_RESOURCES = [CategoryResource::class, ProductResource::class];

    protected function setUp(): void
    {
        parent::setUp();

        Filament::setCurrentPanel('admin');
    }

    public function test_cafe_admin_cannot_edit_users(): void
    {
        $cafeAdmin = $this->makeUser('cafe_admin');

        $this->actingAs($cafeAdmin)->get(UserResource::getUrl('edit', ['record' => $cafeAdmin]))->assertForbidden();
        $this->actingAs($cafeAdmin)->get(UserResource::getUrl('create'))->assertForbidden();
    }

    public function test_cafe_admin_only_reaches_the_cafe_menu(): void
    {
        $this->actingAs($this->makeUser('cafe_admin'));

        foreach (Filament::getResources() as $resource) {
            $response = $this->get($resource::getUrl());

            in_array($resource, self::CAFE_RESOURCES, true) ? $response->assertOk() : $response->assertForbidden();
        }
    }

    public function test_cinema_admin_reaches_every_resource(): void
    {
        $this->actingAs($this->makeUser('cinema_admin'));

        foreach (Filament::getResources() as $resource) {
            $this->get($resource::getUrl())->assertOk();
            $this->get($resource::getUrl('create'))->assertOk();
        }
    }

    public function test_cafe_admin_does_not_get_revenue_or_movie_widgets(): void
    {
        $widgets = [StatsOverview::class, RevenueChart::class, NowPlayingWidget::class, ClosedSchedulesWidget::class];

        $this->actingAs($this->makeUser('cafe_admin'))->get('/admin')->assertOk();
        foreach ($widgets as $widget) {
            $this->assertFalse($widget::canView(), $widget);
        }

        $this->actingAs($this->makeUser('cinema_admin'))->get('/admin')->assertOk();
        foreach ($widgets as $widget) {
            $this->assertTrue($widget::canView(), $widget);
        }
    }

    public function test_customers_cannot_open_the_panel(): void
    {
        $this->actingAs($this->makeUser())->get('/admin')->assertForbidden();
    }
}
