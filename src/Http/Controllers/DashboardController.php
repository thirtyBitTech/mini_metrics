<?php

namespace ThirtyBitTech\MiniMetrics\Http\Controllers;

use Statamic\Http\Controllers\CP\CpController;

class DashboardController extends CpController
{
    public function index()
    {

        return view('mini-metrics::dashboard', [
            'title' => 'Analytics'
        ]);
    }
}
