<template>
    <Card :inset="true">
        <div class="mm-panel-head">By Country</div>

        <div v-if="items.length" class="mm-table">
            <Table>
                <TableColumns>
                    <TableColumn>Country</TableColumn>
                    <TableColumn class="text-right">Visitors</TableColumn>
                </TableColumns>
                <TableRows>
                    <TableRow v-for="(item, index) in visible" :key="index">
                        <TableCell class="break-all">{{ item.country }}</TableCell>
                        <TableCell class="text-right">{{ item.visitors }}</TableCell>
                    </TableRow>
                </TableRows>
            </Table>

            <button v-if="items.length > limit" class="mm-showmore" @click="showAll = !showAll">
                {{ showAll ? 'Show less' : `Show ${items.length - limit} more` }}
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
            items: [],
            showAll: false,
            limit: 5
        }
    },

    computed: {
        visible() {
            return this.showAll ? this.items : this.items.slice(0, this.limit)
        }
    },

    mounted() {
        this.fetch()
    },

    methods: {
        async fetch() {
            if (!this.query) return;

            await fetch(`/cp/mini-metrics/api/top-countries?${this.query}`)
                .then(res => res.json())
                .then(res => {
                    this.items = res
                    this.showAll = false
                })
                .catch(err => console.log(err))
        }
    }
}
</script>
