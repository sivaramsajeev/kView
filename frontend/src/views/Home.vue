<template>
    <section class="hero">
        <h1 class="title">kView</h1>
        <p class="subtitle">Your Minimal Kafka Explorer.</p>

        <div class="buttons">
            <router-link class="btn" to="/topics">Topics</router-link>
            <router-link class="btn" to="/brokers">Brokers</router-link>
        </div>
    </section>
</template>

<style scoped>
.hero {
    display: flex;
    flex-direction: column;
    align-items: center;
    padding: 96px 24px;
    text-align: center;
    gap: 16px;
}

.title {
    font-size: 48px;
    font-weight: 700;
    letter-spacing: -0.5px;
    background: linear-gradient(315deg, #d89508, #ae4421);
    -webkit-background-clip: text;
    background-clip: text;
    color: transparent;
}

.subtitle {
    margin-top: 8px;
    font-size: 18px;
    color: #666;
    font-weight: 400;
}

.buttons {
    margin-top: 32px;
    display: flex;
    gap: 16px;
}

.btn {
    padding: 10px 20px;
    font-size: 15px;
    font-weight: 500;
    border-radius: 8px;
    text-decoration: none;
    border: 1px solid #ccc;
    transition:
        border-color 0.2s,
        background-color 0.2s,
        color 0.2s,
        transform 0.15s;
    color: #444;
}

.btn:hover {
    border-color: #ae4421;
    background: rgba(222, 135, 40, 0.08);
    color: #ae4421;
    transform: translateY(-2px);
}
</style>
