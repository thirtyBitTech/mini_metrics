<?php

namespace ThirtyBitTech\MiniMetrics\Tests;

use ThirtyBitTech\MiniMetrics\ServiceProvider;
use Statamic\Testing\AddonTestCase;

abstract class TestCase extends AddonTestCase
{
    protected string $addonServiceProvider = ServiceProvider::class;
}
