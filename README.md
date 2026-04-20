# paper5-ndb-k8s

**Replication Package — Paper 5**

> *Native In-Memory HA vs. External Write-Behind Caching: Empirical Comparison of MySQL NDB DataMemory and Redis Write-Behind under Kubernetes Failure Injection*

**Authors:** Imane Jerrari, Ismail Assayad
**Institution:** Laboratory of Information Systems (LIS), Hassan II University of Casablanca, Morocco
**License:** Apache 2.0

---

## 📊 Key Results

| Metric | NDB DataMemory | Redis WB (Paper 4) |
|--------|---------------|-------------------|
| Write latency | 3.817 ms | 0.759 ms |
| RTO (n=50) | 0.569 s | 0.257 s |
| RPO (n=30) | **0.0%** | 2.6%–52.2% |
| Throughput (1 client) | 123.3 w/s | 1,215 w/s |

**Main finding:** NDB DataMemory is the only system to achieve RPO=0% natively while maintaining RTO < 1s, without any external caching layer.

---

## 📁 Repository Structure

```
paper5-ndb-k8s/
├── data/                          # Raw experimental datasets
│   ├── ndb_latency_raw_*.csv      # n=5,000 write latency measurements
│   ├── ndb_rto_raw_*.csv          # n=50 RTO pod-deletion tests
│   ├── ndb_rpo_n30_raw_*.csv      # n=30 RPO measurement sequences
│   └── ndb_tp_final_raw_*.csv     # n=10 throughput runs per concurrency
├── manifests/                     # Kubernetes deployment manifests
│   ├── kind-ndb.yaml              # kind 4-node cluster config
│   ├── ndb-configmap-v6.yaml      # NDB config.ini (DataMemory=128MB)
│   ├── ndb-services.yaml          # Headless services (publishNotReadyAddresses)
│   ├── ndb-mgmd-v3.yaml           # Management Node StatefulSet
│   └── ndb-data-v3.yaml           # Data Nodes StatefulSet (x2)
├── benchmarks/                    # Python benchmark scripts
│   ├── benchmark_latency_ndb.py   # Write latency (n=5,000)
│   ├── benchmark_rto_ndb.py       # RTO pod-deletion (n=50)
│   ├── benchmark_rpo_n30.py       # RPO measurement (n=30)
│   └── benchmark_throughput_final.py  # Throughput (n=10 runs)
├── stats/                         # Statistical results (JSON)
│   ├── ndb_rpo_n30_stats_*.json
│   └── ndb_tp_final_stats_*.json
└── README.md
```

---

## 🚀 Reproduction Instructions

### Prerequisites

- Windows 11 + WSL2 Ubuntu 24.04
- Docker Desktop v28+
- Python 3.11 + mysql-connector-python

### Step 1 — Install kind and kubectl

```bash
sudo curl -Lo /usr/local/bin/kind https://kind.sigs.k8s.io/dl/v0.20.0/kind-linux-amd64
sudo chmod +x /usr/local/bin/kind

mkdir -p ~/bin
curl -Lo ~/bin/kubectl "https://dl.k8s.io/release/v1.27.3/bin/linux/amd64/kubectl"
chmod +x ~/bin/kubectl
export PATH=$HOME/bin:$PATH
```

### Step 2 — Create kind cluster

```bash
kind create cluster --config manifests/kind-ndb.yaml
```

### Step 3 — Load NDB image into kind

```bash
docker pull mysql/mysql-cluster:8.0
kind load docker-image mysql/mysql-cluster:8.0 --name iaha-ndb
```

### Step 4 — Deploy NDB Cluster

```bash
kubectl create namespace paper5

# Apply in order
kubectl apply -f manifests/ndb-configmap-v6.yaml
kubectl apply -f manifests/ndb-services.yaml
kubectl apply -f manifests/ndb-data-v3.yaml
sleep 20
kubectl apply -f manifests/ndb-mgmd-v3.yaml

# Wait for all pods to be Running (~3 minutes)
kubectl get pods -n paper5 -w
```

### Step 5 — Initialize SQL Node

```bash
kubectl apply -f manifests/ndb-mysql.yaml
kubectl get pods -n paper5 -w
```

### Step 6 — Verify cluster

```bash
kubectl exec -n paper5 ndb-mgmd-0 -- ndb_mgm \
  -c ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local:1186 \
  -e "show"
```

Expected output:
```
[ndbd(NDB)]     2 node(s)
id=2    @10.244.x.x  (mysql-8.0.32 ndb-8.0.32, Nodegroup: 0)
id=3    @10.244.x.x  (mysql-8.0.32 ndb-8.0.32, Nodegroup: 0)
[mysqld(API)]   2 node(s)
id=4    @10.244.x.x  (mysql-8.0.32 ndb-8.0.32)
```

### Step 7 — Install Python dependencies

```bash
pip3 install mysql-connector-python --break-system-packages
```

### Step 8 — Start port-forward

```bash
kubectl port-forward -n paper5 svc/ndb-mysql 3306:3306 &
```

### Step 9 — Run benchmarks

```bash
cd benchmarks/

# Latency benchmark (n=5,000) — ~5 minutes
python3 benchmark_latency_ndb.py

# RTO benchmark (n=50) — ~10 minutes
python3 benchmark_rto_ndb.py

# RPO benchmark (n=30) — ~60 minutes
python3 benchmark_rpo_n30.py

# Throughput benchmark (n=10 runs) — ~20 minutes
python3 benchmark_throughput_final.py
```

---

## 📐 Experimental Environment

| Parameter | Value |
|-----------|-------|
| Host OS | Windows 11 + WSL2 Ubuntu 24.04 |
| Docker Desktop | v28.3.2 |
| kind | v0.20.0, cluster `iaha-ndb` |
| Kubernetes | v1.27.3 (1 CP + 3 workers) |
| NDB Cluster | mysql/mysql-cluster:8.0 (ndb-8.0.32) |
| DataMemory | 128 MB per data node |
| NoOfReplicas | 2 (synchronous replication) |
| WSL2 RAM | 7.7 GB |
| CPU | 4 vCPU |

---

## ⚠️ Known Deployment Challenges

**DNS chicken-and-egg:** NDB Management Node validates all hostnames at startup. Solution: `publishNotReadyAddresses: true` on headless services (already in manifests).

**Image loading:** NDB images must be loaded into kind nodes explicitly:
```bash
kind load docker-image mysql/mysql-cluster:8.0 --name iaha-ndb
```

**50-client throughput:** Connection saturation occurs at 50 concurrent clients under DataMemory=128MB. This is documented as Finding TP-NDB-3 in the paper.

---

## 📎 Related Work

| Paper | Repository | Status |
|-------|-----------|--------|
| HABench (Paper 1) | [paper4-redis-wb-k8s](https://github.com/imanejerrari-etu-bit/paper4-redis-wb-k8s) | Under review |
| Paper 3 (TOPSIS) | [paper4-redis-wb-k8s](https://github.com/imanejerrari-etu-bit/paper4-redis-wb-k8s) | Under review |
| Paper 4 (Redis WB) | [paper4-redis-wb-k8s](https://github.com/imanejerrari-etu-bit/paper4-redis-wb-k8s) | Under review |
| **Paper 5 (NDB)** | **this repo** | Under review |

---

## 📬 Contact

**Imane Jerrari** — imane.jerrari-etu@etu.univh2c.ma
**Ismail Assayad** — iassayad@gmail.com

Laboratory of Information Systems (LIS)
Faculty of Sciences Ain Chock
Hassan II University of Casablanca, Morocco
