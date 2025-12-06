<template>
    <div>
        <h2>Topics</h2>

        <button @click="store.load()">Refresh</button>

        <div v-if="store.loading">Loading...</div>
        <div v-else>
            <ul>
                <li v-for="t in store.topics" :key="t.name">
                    <router-link :to="`/topics/${t.name}`">{{
                        t.name
                    }}</router-link>
                </li>
            </ul>
        </div>
    </div>
</template>

<script>
import { useKafkaStore } from "../stores/kafka";
export default {
    setup() {
        const store = useKafkaStore();
        if (store.topics.length === 0) {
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
    --color-primary: #2d6cdf;
    --color-primary-hover: #1f54b3;
}

div {
    max-width: 720px;
    margin: 0 auto;
    padding: var(--space-xl) var(--space-lg);
}

h2 {
    font-size: 24px;
    font-weight: 600;
    margin-bottom: var(--space-lg);
    color: var(--color-text);
}

button {
    padding: var(--space-sm) var(--space-md);
    border-radius: var(--radius);
    border: 1px solid var(--color-primary);
    background: var(--color-primary);
    color: #fff;
    font-size: 14px;
    cursor: pointer;
    transition: background 0.2s ease;
}

button:hover {
    background: var(--color-primary-hover);
}

ul {
    list-style: none;
    padding: 0;
    margin-top: var(--space-lg);
    display: flex;
    flex-direction: column;
    gap: var(--space-sm);
}

li {
    padding: var(--space-md);
    border: 1px solid var(--color-border);
    border-radius: var(--radius);
    background: var(--color-card);
    transition:
        transform 0.15s ease,
        box-shadow 0.15s ease;
}

li:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.06);
}

a {
    text-decoration: none;
    color: var(--color-text);
    font-size: 16px;
    font-weight: 500;
}
</style>
