<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Database connection
    |--------------------------------------------------------------------------
    |
    | The name of the database connection used to store and read page views.
    | Because the addon records a row for every front-end request, high-traffic
    | sites may prefer to keep this data on a separate database so it doesn't
    | bloat the main application database.
    |
    | Leave this null to use the app's default connection.
    |
    | To use a dedicated database, set MINI_METRICS_DB_CONNECTION=mini_metrics
    | and fill in the MINI_METRICS_DB_* credentials below — the addon registers
    | that connection for you, so you don't have to touch config/database.php.
    | (You can also point this at any connection you've defined yourself.)
    |
    | Then run `php artisan migrate` so the `page_views` table is created there.
    |
    */

    'connection' => env('MINI_METRICS_DB_CONNECTION'),

    /*
    |--------------------------------------------------------------------------
    | Addon-managed connections
    |--------------------------------------------------------------------------
    |
    | These connections are merged into Laravel's database config at runtime, so
    | you can configure a dedicated analytics database entirely from your .env
    | without editing config/database.php. Point 'connection' above at one of
    | these names (e.g. "mini_metrics") to use it.
    |
    | Example .env for a separate MySQL database:
    |
    |   MINI_METRICS_DB_CONNECTION=mini_metrics
    |   MINI_METRICS_DB_HOST=127.0.0.1
    |   MINI_METRICS_DB_PORT=3306
    |   MINI_METRICS_DB_DATABASE=mini_metrics
    |   MINI_METRICS_DB_USERNAME=root
    |   MINI_METRICS_DB_PASSWORD=secret
    |
    */

    'connections' => [
        'mini_metrics' => [
            'driver' => env('MINI_METRICS_DB_DRIVER', 'mysql'),
            'url' => env('MINI_METRICS_DB_URL'),
            'host' => env('MINI_METRICS_DB_HOST', '127.0.0.1'),
            'port' => env('MINI_METRICS_DB_PORT', '3306'),
            'database' => env('MINI_METRICS_DB_DATABASE', 'mini_metrics'),
            'username' => env('MINI_METRICS_DB_USERNAME', 'root'),
            'password' => env('MINI_METRICS_DB_PASSWORD', ''),
            'unix_socket' => env('MINI_METRICS_DB_SOCKET', ''),
            'charset' => env('MINI_METRICS_DB_CHARSET', 'utf8mb4'),
            'collation' => env('MINI_METRICS_DB_COLLATION', 'utf8mb4_unicode_ci'),
            'prefix' => '',
            'prefix_indexes' => true,
            'strict' => true,
            'engine' => null,
        ],
    ],

    /*
    |--------------------------------------------------------------------------
    | Excluded paths
    |--------------------------------------------------------------------------
    |
    | Requests whose path matches any of these patterns will not be recorded
    | as page views. Patterns support wildcards (e.g. "assets/*").
    |
    */

    'exclude' => [
        //
    ],

];
