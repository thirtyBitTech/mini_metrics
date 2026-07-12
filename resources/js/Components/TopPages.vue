<template>
    <Card :inset="true">
        <div class="mm-panel-head">Top Pages</div>

        <div v-if="pages.length" class="mm-table">
            <Table>
                <TableColumns>
                    <TableColumn>Page</TableColumn>
                    <TableColumn class="text-right">Visitors</TableColumn>
                </TableColumns>
                <TableRows>
                    <TableRow v-for="(page, index) in visible" :key="index">
                        <TableCell class="break-all">{{ page.page }}</TableCell>
                        <TableCell class="text-right">{{ page.visitors }}</TableCell>
                    </TableRow>
                </TableRows>
            </Table>

            <button v-if="pages.length > limit" class="mm-showmore" @click="showAll = !showAll">
                {{ showAll ? 'Show less' : `Show ${pages.length - limit} more` }}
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
            pages: [],
            showAll: false,
            limit: 5
        }
    },

    computed: {
        visible() {
            return this.showAll ? this.pages : this.pages.slice(0, this.limit)
        }
    },

    mounted() {
        this.fetch()
    },

    methods: {
        async fetch() {
            if (!this.query) return;

            await fetch(`/cp/mini-metrics/api/top-pages?${this.query}`)
                .then(res => res.json())
                .then(res => {
                    this.pages = res
                    this.showAll = false
                })
                .catch(err => console.log(err))
        }
    }
}
</script>
