<template>
    <Card :inset="true">
        <Aggregates :query="query" />

        <div ref="chart" class="mm-chart"></div>
    </Card>
</template>

<script>
import { Card } from '@statamic/cms/ui';
import { Chart } from 'frappe-charts';
import Aggregates from './Aggregates.vue';

export default {
    props: {
        query: {
            type: String,
            default: null
        }
    },

    components: {
        Card,
        Aggregates
    },

    watch: {
        query() {
            this.fetch()
        }
    },

    data() {
        return {
            chart: null,
            labels: [],
            series: []
        }
    },

    mounted() {
        this.fetch()
    },

    beforeUnmount() {
        this.chart = null
    },

    methods: {
        async fetch() {
            if (!this.query) return;

            await fetch(`/cp/mini-metrics/api/timeseries?${this.query}`)
                .then(res => res.json())
                .then(({ labels, series }) => {
                    this.labels = labels
                    this.series = series
                    this.renderChart()
                })
                .catch(err => console.log(err))
        },

        renderChart() {
            const data = {
                labels: this.labels,
                datasets: [{
                    name: 'Visitors',
                    values: this.series
                }]
            }

            if (this.chart) {
                this.chart.update(data)
                return
            }

            this.chart = new Chart(this.$refs.chart, {
                type: 'line',
                height: 300,
                colors: ['#8b5cf6'],
                lineOptions: {
                    regionFill: 1,
                    hideDots: 0
                },
                axisOptions: {
                    xAxisMode: 'tick'
                },
                data
            })
        }
    }
}
</script>
