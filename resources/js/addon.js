import '../css/addon.css';
import Dashboard from './Components/Dashboard.vue';

Statamic.booting(() => {
    Statamic.$components.register('mini-metrics', Dashboard);
});