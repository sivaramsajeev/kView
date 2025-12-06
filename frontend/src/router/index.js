import { createRouter, createWebHistory } from "vue-router";
import Home from "../views/Home.vue";
import Topics from "../views/Topics.vue";
import TopicDetail from "../views/TopicDetail.vue";
import Brokers from "../views/Brokers.vue";
import BrokerDetail from "../views/BrokerDetail.vue";

export default createRouter({
  history: createWebHistory(),
  routes: [
    { path: "/", component: Home },
    { path: "/topics", component: Topics },
    { path: "/topics/:name", component: TopicDetail },
    { path: "/brokers", component: Brokers },
    { path: "/brokers/:id", component: BrokerDetail },
  ],
});
