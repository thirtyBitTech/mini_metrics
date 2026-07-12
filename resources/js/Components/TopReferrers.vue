<template>
    <Card :inset="true">
        <div class="mm-panel-head">Top Referrers</div>

        <div v-if="referrers.length" class="mm-table">
            <Table>
                <TableColumns>
                    <TableColumn>Referrer</TableColumn>
                    <TableColumn class="text-right">Visitors</TableColumn>
                </TableColumns>
                <TableRows>
                    <TableRow v-for="(referrer, index) in visible" :key="index">
                        <TableCell class="break-all">{{ referrer.source ? referrer.source : 'Other/Direct' }}</TableCell>
                        <TableCell class="text-right">{{ referrer.visitors }}</TableCell>
                    </TableRow>
                </TableRows>
            </Table>

            <button v-if="referrers.length > limit" class="mm-showmore" @click="showAll = !showAll">
                {{ showAll ? 'Show less' : `Show ${referrers.length - limit} more` }}
            </button>
        </div>

        <div v-else class="mm-empty">No Data</div>
    </Card>
</template>

<script>
import { Card, Table, TableColumns, TableColumn, TableRows, TableRow, TableCell } from '@statamic/cms/ui';

export default {
    props: {
        query: {
            type: String,
            default: null
        }
    },

    components: {
        Card, Table, TableColumns, TableColumn, TableRows, TableRow, TableCell
    },

    watch: {
        query() {
            this.fetch()
        }
    },

    data() {
        return {
            error: null,
            referrers: [],
            showAll: false,
            limit: 5
        }
    },

    computed: {
        visible() {
            return this.showAll ? this.referrers : this.referrers.slice(0, this.limit)
        }
    },

    mounted() {
        this.fetch()
    },

    methods: {
        async fetch() {
            if (!this.query) return;

            await fetch(`/cp/mini-metrics/api/top-referrers?${this.query}`)
                .then(res => res.json())
                .then(res => {
                    this.referrers = res
                    this.showAll = false
                })
                .catch(err => console.log(err))
        }
    },
}
</script>
