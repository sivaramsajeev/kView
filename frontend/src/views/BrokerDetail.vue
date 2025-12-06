<template>
    <div class="page-container">
        <h2>Broker {{ id }}</h2>

        <div v-if="!broker" class="empty-state">Broker not found</div>

        <div v-else class="detail-block">
            <p><strong>Host:</strong> {{ broker.host }}</p>
            <p><strong>Port:</strong> {{ broker.port }}</p>
        </div>
    </div>
</template>

<script>
import { useKafkaStore } from "../stores/kafka";
import { useRoute } from "vue-router";

export default {
    setup() {
        const route = useRoute();
        const store = useKafkaStore();
        const id = route.params.id;
        const broker = store.brokers.find((b) => String(b.id) === id);
        return { id, broker };
    },
};
</script>

<style scoped>
.page-container {
    padding: 1rem;
}

h2 {
    margin-bottom: 0.5rem;
}

.detail-block p {
    margin: 0.25rem 0;
}

.empty-state {
    margin-top: 0.5rem;
    color: #888;
}
</style>
