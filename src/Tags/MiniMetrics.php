<?php 

namespace ThirtyBitTech\MiniMetrics\Tags;

use Statamic\Tags\Tags;

class MiniMetrics extends Tags
{
    public function index()
    {
        // Logic to handle the tag
        return view('mini-metrics::dashboard', ['data' => $this->getData()]);
    }

    private function getData()
    {
        // Custom logic to retrieve data
        return [];
    }
}