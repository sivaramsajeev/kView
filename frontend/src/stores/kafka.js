import { defineStore } from "pinia";
import { fetchTopics, fetchBrokers } from "../services/api";

export const useKafkaStore = defineStore("kafka", {
  state: () => ({
    topics: [],
    brokers: [],
    loading: false,
    error: null,
  }),

  actions: {
    async load() {
      this.loading = true;
      this.error = null;
      try {
        const [topics, brokers] = await Promise.all([
          fetchTopics(),
          fetchBrokers(),
        ]);
        this.topics = topics.topics;
        this.brokers = brokers.brokers;
      } catch (e) {
        this.error = e;
      } finally {
        this.loading = false;
      }
    },
  },
});
