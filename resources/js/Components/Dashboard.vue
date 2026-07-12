<template>
    <div class="mini-metrics">
        <div class="mm-header">
            <Heading text="Analytics" size="xl" icon="chart-monitoring-indicator" />

            <div class="mm-range">
                <Text size="sm" variant="subtle" text="Range:" />
                <div class="mm-select-wrap">
                    <Select
                        v-model="range"
                        :options="ranges"
                        option-label="label"
                        option-value="value"
                        size="sm"
                    />
                </div>
            </div>
        </div>

        <div v-if="range === 'custom'" class="mm-custom">
            <div class="mm-daterange">
                <DateRangePicker
                    v-model="customRange"
                    granularity="day"
                    clearable
                />
            </div>
        </div>

        <VisitorOverview :query="query" />

        <TopPages :query="query" />

        <div class="mm-two">
            <TopReferrers :query="query" />
            <TopBrowser :query="query" />
        </div>

        <TopCountries :query="query" />
    </div>
</template>

<script>
import { Heading, Text, Select, DateRangePicker } from "@statamic/cms/ui";
import TopBrowser from "./TopBrowser.vue";
import TopCountries from "./TopCountries.vue";
import TopReferrers from "./TopReferrers.vue";
import TopPages from "./TopPages.vue";
import VisitorOverview from "./VisitorOverview.vue";

export default {
    components: {
        Heading,
        Text,
        Select,
        DateRangePicker,
        VisitorOverview,
        TopReferrers,
        TopBrowser,
        TopCountries,
        TopPages
    },

    data() {
        return {
            range: '1_week',
            customRange: null,
            ranges: [
                { label: 'Today', value: 'today' },
                { label: '7 Days', value: '1_week' },
                { label: '30 Days', value: '30_days' },
                { label: '6 Months', value: '6_months' },
                { label: '12 Months', value: '12_months' },
                { label: 'Custom range', value: 'custom' },
            ]
        }
    },

    computed: {
        // A query string the cards append to their API calls. For a custom range we
        // only emit it once both dates are chosen; until then it stays null and the
        // cards keep showing their previous data.
        query() {
            if (this.range === 'custom') {
                // DateValue.toString() can be a zoned datetime like
                // "2026-07-05T00:00:00+03:00[Asia/Riyadh]"; we only want the
                // YYYY-MM-DD date part.
                const from = this.customRange && this.customRange.start ? this.customRange.start.toString().slice(0, 10) : null;
                const to = this.customRange && this.customRange.end ? this.customRange.end.toString().slice(0, 10) : null;

                return from && to ? `period=custom&from=${from}&to=${to}` : null;
            }

            return `period=${this.range}`;
        }
    }
}
</script>
