# 📊 Raspberry Monitoring Stack

Lightweight monitoring stack using Docker, Prometheus, and Node Exporter on Raspberry Pi.

---

## 🚀 Services

- Prometheus → metrics collection  
- Node Exporter → system metrics (CPU, RAM, disk)

---

## 📁 Structure

.
├── docker-compose.yml  
├── prometheus.yml  
├── install_node_exporter.sh  
├── Raspberry-docker.sh  

---

## ⚙️ Requirements

- Docker  
- Docker Compose  

---

## 🛠️ Installation

```bash
git clone https://github.com/BrayanDamian1999/Grafana.git
cd TU_REPO
chmod +x *.sh
docker compose up -d