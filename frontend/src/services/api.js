const API_BASE = "";

export async function fetchTopics() {
  const res = await fetch(`${API_BASE}/api/topics`);
  if (!res.ok) throw new Error("failed to load topics");
  return res.json();
}

export async function fetchBrokers() {
  const res = await fetch(`${API_BASE}/api/brokers`);
  if (!res.ok) throw new Error("failed to load brokers");
  return res.json();
}
