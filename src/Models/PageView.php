<?php

namespace ThirtyBitTech\MiniMetrics\Models;

use Illuminate\Database\Eloquent\Model;

class PageView extends Model
{
    /** @var array */
    protected $fillable = [
        'session',
        'uri',
        'source',
        'country',
        'browser',
        'device',
    ];

    /**
     * Store page views on the connection configured for the addon, falling back
     * to the app's default connection when none is set. This lets sites keep the
     * high-volume analytics data on a separate database.
     */
    public function getConnectionName()
    {
        return config('mini-metrics.connection') ?: parent::getConnectionName();
    }

    public function setSourceAttribute($value): void
    {
        $this->attributes['source'] = $value
            ? preg_replace('/https?:\/\/(www\.)?([a-z\-\.]+)\/?.*/i', '$2', $value)
            : $value;
    }

    public function setCountryAttribute($value): void
    {
        $this->attributes['country'] = \Locale::getDisplayRegion($value, 'en');
    }

    public function getTypeAttribute($value): string
    {
        return ucfirst($value);
    }

    public function scopeFilter($query, $period = 'today')
    {
        if ($period === 'custom') {
            $from = request('from');
            $to = request('to');

            if ($from && $to) {
                return $query->whereBetween('created_at', [
                    \Illuminate\Support\Carbon::parse($from)->startOfDay(),
                    \Illuminate\Support\Carbon::parse($to)->endOfDay(),
                ]);
            }

            return $query->whereDate('created_at', today());
        }

        if ($period !== 'today') {
            [$interval, $unit] = explode('_', $period);

            return $query->where('created_at', '>=', now()->sub($unit, $interval));
        }

        return $query->whereDate('created_at', today());
    }
}