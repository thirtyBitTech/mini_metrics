<?php

namespace ThirtyBitTech\MiniMetrics\Http\Controllers\Api;

use Illuminate\Http\Request;
use Statamic\Http\Controllers\CP\CpController;

use ThirtyBitTech\MiniMetrics\Models\PageView;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;

class TopReferrersController extends CpController
{
    public function fetch(Request $request)
    {


        $topRef = $this->topReferrers();

        return $topRef;


        // return [
        //     '0'=> [
        //         'source' => 'Chrome',
        //         'visitors' => '2',
        //     ],
        //     '1'=> [
        //         'source' => 'Chrome',
        //         'visitors' => '2',
        //     ],
        //     '2'=> [
        //         'source' => 'Chrome',
        //         'visitors' => '2',
        //     ]
        // ];
    }

    protected function topReferrers(): Collection
    {
        return PageView::query()
            ->scopes(['filter' => [request()->get('period')]])
            ->select('source', DB::raw('count(*) as visitors'))
            ->whereNotNull('source')
            ->groupBy('source')
            ->orderByDesc('visitors')
            ->get();
    }
}
