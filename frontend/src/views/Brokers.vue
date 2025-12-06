<template>
    <div class="brokers-page">
        <div class="header-row">
            <h2 class="page-title">Brokers</h2>
            <button class="refresh-btn" @click="store.load()">Refresh</button>
        </div>

        <ul class="broker-list">
            <li v-for="b in store.brokers" :key="b.id" class="broker-item">
                <router-link :to="`/brokers/${b.id}`" class="broker-link">
                    {{ b.host }}:{{ b.port }}
                </router-link>
            </li>
        </ul>
    </div>
</template>

<script>
import { useKafkaStore } from "../stores/kafka";

export default {
    setup() {
        const store = useKafkaStore();
        if (store.brokers.length === 0) {
            store.load();
        }
        return { store };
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
    --color-primary: #333;
}

.brokers-page {
    max-width: 720px;
    margin: 0 auto;
    padding: var(--space-xl) var(--space-lg);
}

.header-row {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: var(--space-lg);
}

.page-title {
    font-size: 24px;
    font-weight: 600;
    color: var(--color-text);
}

.refresh-btn {
    background: var(--color-text);
    color: #ffffff;
    border: none;
    padding: var(--space-sm) var(--space-md);
    font-size: 14px;
    border-radius: var(--radius);
    cursor: pointer;
    transition:
        background 0.2s ease,
        transform 0.1s ease;
}

.refresh-btn:hover {
    background: #000;
    transform: translateY(-1px);
}

.broker-list {
    list-style: none;
    padding: 0;
    display: flex;
    flex-direction: column;
    gap: var(--space-sm);
}

.broker-item {
    padding: var(--space-md);
    border: 1px solid var(--color-border);
    border-radius: var(--radius);
    background: var(--color-card);
    transition:
        transform 0.15s ease,
        box-shadow 0.15s ease;
}

.broker-item:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.06);
}

.broker-link {
    text-decoration: none;
    color: var(--color-text);
    font-size: 15px;
    font-weight: 500;
}
</style>
