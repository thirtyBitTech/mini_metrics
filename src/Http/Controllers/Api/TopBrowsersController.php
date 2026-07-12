<?php

namespace ThirtyBitTech\MiniMetrics\Http\Controllers\Api;

use Illuminate\Http\Request;
use Statamic\Http\Controllers\CP\CpController;
use ThirtyBitTech\MiniMetrics\Models\PageView;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;



class TopBrowsersController extends CpController
{
    public function fetch(Request $request)
    {

        $topBrowsers =  $this->getBrowsers();

        return $topBrowsers;

        // return  [
        //     '0'=> [
        //         'browser' => 'Chrome',
        //         'visitors' => '12',
        //     ],
        //     '1'=> [
        //         'browser' => 'Chrome',
        //         'visitors' => '12',
        //     ]
        // ];
    }

    protected function getBrowsers(): Collection
    {
        return PageView::query()
            ->scopes(['filter' => [request()->get('period')]])
            ->select('browser', DB::raw('count(*) as visitors'))
            ->groupBy('browser')
            ->orderByDesc('visitors')
            ->get();
    }
}
