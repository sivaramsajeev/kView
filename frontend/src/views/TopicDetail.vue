<template>
    <div class="topic-page">
        <h2 class="topic-title">{{ name }}</h2>

        <div v-if="!topic" class="not-found">Topic not found</div>

        <div v-else>
            <h3 class="section-title">Partitions</h3>

            <ul class="partition-list">
                <li
                    v-for="p in topic.partitions"
                    :key="p.id"
                    class="partition-item"
                >
                    <span class="pid">#{{ p.id }}</span>
                    <span class="leader">Leader: {{ p.leader }}</span>
                </li>
            </ul>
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
        const name = route.params.name;
        const topic = store.topics.find((t) => t.name === name);
        return { name, topic };
    },
};
</script>

<style scoped>
:root {
    --space-xs: 4px;
    --space-sm: 8px;
    --space-md: 16px;
    --space-lg: 24px;
    --space-xl: 32px;
    --radius: 8px;
    --color-bg: #ffffff;
    --color-card: #f7f7f8;
    --color-border: #e5e5e5;
    --color-text: #1a1a1a;
}

.topic-page {
    max-width: 720px;
    margin: 0 auto;
    padding: var(--space-xl) var(--space-lg);
}

.topic-title {
    font-size: 24px;
    font-weight: 600;
    margin-bottom: var(--space-lg);
    color: var(--color-text);
}

.not-found {
    padding: var(--space-md);
    background: #fff3f3;
    border: 1px solid #ffb3b3;
    color: #a33;
    border-radius: var(--radius);
    font-size: 15px;
}

.section-title {
    font-size: 18px;
    font-weight: 600;
    margin-bottom: var(--space-md);
    color: var(--color-text);
}

.partition-list {
    list-style: none;
    padding: 0;
    display: flex;
    flex-direction: column;
    gap: var(--space-sm);
}

.partition-item {
    display: flex;
    justify-content: space-between;
    padding: var(--space-md);
    border: 1px solid var(--color-border);
    border-radius: var(--radius);
    background: var(--color-card);
    font-size: 15px;
    transition:
        transform 0.15s ease,
        box-shadow 0.15s ease;
}

.partition-item:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.06);
}

.pid {
    font-weight: 600;
}

.leader {
    color: #555;
}
</style>
