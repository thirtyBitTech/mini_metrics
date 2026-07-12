<?php

namespace ThirtyBitTech\MiniMetrics\Http\Controllers\Api;

use Illuminate\Http\Request;
use Statamic\Http\Controllers\CP\CpController;

use ThirtyBitTech\MiniMetrics\Models\PageView;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;


class TopCountriesController extends CpController
{
    public function fetch(Request $request)
    {

        $topCountries =  $this->topCountries();

        return $topCountries;

        // return  [
        //     '0'=> [
        //         'country' => 'Chrome',
        //         'visitors' => '12',
        //     ],
        //     '1'=> [
        //         'country' => 'Chrome',
        //         'visitors' => '12',
        //     ]
        // ];
    }

   
    protected function topCountries(): Collection
    {
        return PageView::query()
            ->scopes(['filter' => [request()->get('period')]])
            ->select('country', DB::raw('count(*) as visitors'))
            ->groupBy('country')
            ->orderByDesc('visitors')
            ->get();
    }
}
