<?php

use Illuminate\Support\Facades\Route;
use ThirtyBitTech\MiniMetrics\Http\Controllers\DashboardController;
use ThirtyBitTech\MiniMetrics\Http\Controllers\Api\TopPagesController;
use ThirtyBitTech\MiniMetrics\Http\Controllers\Api\TopReferrersController;
use ThirtyBitTech\MiniMetrics\Http\Controllers\Api\TopBrowsersController;
use ThirtyBitTech\MiniMetrics\Http\Controllers\Api\TopCountriesController;
use ThirtyBitTech\MiniMetrics\Http\Controllers\Api\TimeseriesController;
use ThirtyBitTech\MiniMetrics\Http\Controllers\Api\AggregatesController;

Route::prefix('mini-metrics')->group(function () {
    Route::get('/', [DashboardController::class, 'index'])->name('simple-analytics.index');

    Route::get('/api/top-pages', [TopPagesController::class, 'fetch'])->name('statamic-analytics.api.top-pages');

    Route::get('/api/top-referrers', [TopReferrersController::class, 'fetch'])->name('statamic-analytics.api.top-referrers');

    Route::get('/api/top-browsers', [TopBrowsersController::class, 'fetch'])->name('statamic-analytics.api.top-browsers');

    Route::get('/api/top-countries', [TopCountriesController::class, 'fetch'])->name('statamic-analytics.api.top-countries');

    Route::get('/api/timeseries', [TimeseriesController::class, 'fetch'])->name('statamic-analytics.api.timeseries');

    Route::get('/api/aggregates', [AggregatesController::class, 'fetch'])->name('statamic-analytics.api.aggregates');
});
