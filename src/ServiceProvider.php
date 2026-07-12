<?php

namespace ThirtyBitTech\MiniMetrics;

use Statamic\Providers\AddonServiceProvider;
use Statamic\Facades\Utility;
use ThirtyBitTech\MiniMetrics\Http\Middleware\Analytics as AnalyticsMiddleware;

class ServiceProvider extends AddonServiceProvider
{
    protected $routes = [
        'cp' => __DIR__.'/../routes/cp.php',
    ];

    protected $vite = [
        'input' => [
            'resources/js/addon.js',
        ],
        'publicDirectory' => 'resources/dist',
    ];

    protected $middlewareGroups = [
        'web' => [
            AnalyticsMiddleware::class,
        ],
    ];

    public function register()
    {
        parent::register();

        // Merge our config early so the connections are available before the
        // database is first touched, then register them onto Laravel's database
        // config. This lets sites point the addon at a dedicated analytics
        // database using MINI_METRICS_DB_* env vars, without editing
        // config/database.php.
        $this->mergeConfigFrom(__DIR__.'/../config/mini-metrics.php', 'mini-metrics');

        foreach ((array) config('mini-metrics.connections', []) as $name => $connection) {
            config()->set("database.connections.{$name}", $connection);
        }
    }

    public function boot()
    {
        parent::boot();

        $this->loadMigrationsFrom(__DIR__.'/../database/migrations');
        $this->loadViewsFrom(__DIR__.'/../resources/views/', 'mini-metrics');

        $this->createNavigation();
    }

    private function createNavigation(): void
    {
        Utility::extend(function () {
            Utility::register('Mini Metrics')
                ->title('Mini Metrics')
                ->navTitle('Mini Metrics')
                ->icon('charts')
                ->description('Track requests to your site.')
                ->view('mini-metrics::dashboard');
        });
    }
}
