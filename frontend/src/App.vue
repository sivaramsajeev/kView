<template>
    <div class="layout">
        <header>
            <div class="nav-container">
                <div class="logo">kView</div>
                <nav>
                    <router-link to="/">Dashboard</router-link>
                    <router-link to="/topics">Topics</router-link>
                    <router-link to="/brokers">Brokers</router-link>
                </nav>
            </div>
        </header>

        <main>
            <router-view />
        </main>

        <footer>
            <div class="footer-container">
                <div class="copy">© {{ new Date().getFullYear() }} kView</div>
                <div class="links">
                    <a
                        href="https://codeberg.org/sivaramsajeev/kView"
                        target="_blank"
                        >Codeberg</a
                    >
                    <a
                        href="https://linkedin.com/in/sivaramsajeev"
                        target="_blank"
                        >LinkedIn</a
                    >
                </div>
            </div>
        </footer>
    </div>
</template>

<style scoped>
.layout {
    display: flex;
    flex-direction: column;
    height: 100vh;
}

header {
    padding: 12px 24px;
    border-bottom: 1px solid #e5e5e5;
    background: #ffffff;
    box-shadow: 0 1px 4px rgba(0, 0, 0, 0.04);
}

.nav-container {
    display: flex;
    align-items: center;
    justify-content: space-between;
}

.logo {
    font-size: 20px;
    font-weight: 600;
    letter-spacing: 0.5px;
    background: linear-gradient(135deg, #eaa925, #a83321, #eaa925);
    -webkit-background-clip: text;
    background-clip: text;
    color: transparent;
    background-size: 200% auto;
    animation: wave 4s linear infinite;
}

@keyframes wave {
    0% {
        background-position: 0% center;
    }
    100% {
        background-position: 200% center;
    }
}

nav {
    display: flex;
    gap: 24px;
}

nav a {
    text-decoration: none;
    color: #444;
    font-size: 15px;
    font-weight: 500;
    transition:
        color 0.2s,
        transform 0.1s;
}

nav a:hover {
    color: #111;
    transform: translateY(-1px);
}

main {
    flex: 1;
    padding: 24px;
    background: #fafafa;
}

/* Footer */
footer {
    padding: 12px 24px;
    border-top: 1px solid #e5e5e5;
    background: #ffffff;
}

.footer-container {
    display: flex;
    align-items: center;
    justify-content: space-between;
}

.copy {
    font-size: 14px;
    color: #666;
}

.links {
    display: flex;
    gap: 16px;
}

.links a {
    text-decoration: none;
    color: #444;
    font-size: 14px;
    font-weight: 500;
    transition: color 0.2s;
}

.links a:hover {
    color: #111;
}
</style>
