<template>
    <div class="mm-stats">
        <div
            v-for="(item, key) in data"
            :key="key"
            class="mm-stat"
        >
            <h5 class="mm-stat-label">{{ getKeyTitle(key) }}</h5>
            <p class="mm-stat-value">
                {{ item.value }}{{ getKeyEnding(key) }}
            </p>
        </div>
    </div>
</template>

<script>
export default {
    props: {
        query: {
            type: String,
            default: null
        }
    },

    watch: {
        query() {
            this.fetch()
        }
    },

    data() {
        return {
            data: []
        }
    },

    mounted() {
        this.fetch()
    },

    methods: {
        getKeyTitle(key) {
            return key.replace('_', ' ');
        },

        getKeyEnding(key) {
            if (key === 'bounce_rate') {
                return '%'
            }

            if (key === 'visit_duration') {
                return 's'
            }

            return;
        },

        async fetch() {
            if (!this.query) return;

            await fetch(`/cp/mini-metrics/api/aggregates?${this.query}`)
                .then(res => res.json())
                .then(res => this.data = res)
                .catch(err => console.log(err))
        },
    }
}
</script>
