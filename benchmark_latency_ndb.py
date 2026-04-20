#!/usr/bin/env python3
"""
Paper 5 — Benchmark Latency NDB DataMemory
Reproduces exact Paper 4 protocol: 5000 writes, warmup 50
Measures mean, P95, P99, StdDev, CV
"""

import mysql.connector
import time
import statistics
import json
import csv
from datetime import datetime

# ── Config ──────────────────────────────────────────────
HOST        = '127.0.0.1'
PORT        = 3306
USER        = 'root'
PASSWORD    = ''
DATABASE    = 'benchmark'
N_WRITES    = 5000
N_WARMUP    = 50
PAYLOAD_LEN = 64
# ────────────────────────────────────────────────────────

def connect():
    return mysql.connector.connect(
        host=HOST, port=PORT,
        user=USER, password=PASSWORD,
        database=DATABASE,
        autocommit=True
    )

def setup(conn):
    cur = conn.cursor()
    cur.execute("DROP TABLE IF EXISTS bench_latency")
    cur.execute("""
        CREATE TABLE bench_latency (
            id      INT AUTO_INCREMENT PRIMARY KEY,
            payload VARCHAR(255) NOT NULL,
            ts      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ) ENGINE=NDBCLUSTER
    """)
    cur.close()
    print("Table bench_latency créée (ENGINE=NDBCLUSTER)")

def run_benchmark(conn):
    payload = 'X' * PAYLOAD_LEN
    cur     = conn.cursor()
    latencies = []

    print(f"Warmup ({N_WARMUP} writes)...")
    for _ in range(N_WARMUP):
        cur.execute(
            "INSERT INTO bench_latency (payload) VALUES (%s)", (payload,)
        )

    print(f"Benchmark ({N_WRITES} writes)...")
    for i in range(N_WRITES):
        t0 = time.perf_counter()
        cur.execute(
            "INSERT INTO bench_latency (payload) VALUES (%s)", (payload,)
        )
        t1 = time.perf_counter()
        latencies.append((t1 - t0) * 1000)  # ms

        if (i + 1) % 500 == 0:
            print(f"  {i+1}/{N_WRITES} writes done...")

    cur.close()
    return latencies

def compute_stats(latencies):
    sorted_l = sorted(latencies)
    n        = len(sorted_l)
    mean     = statistics.mean(sorted_l)
    stdev    = statistics.stdev(sorted_l)
    p95      = sorted_l[int(n * 0.95)]
    p99      = sorted_l[int(n * 0.99)]
    cv       = (stdev / mean) * 100
    return {
        "n":      n,
        "mean":   round(mean,  4),
        "stdev":  round(stdev, 4),
        "p95":    round(p95,   4),
        "p99":    round(p99,   4),
        "cv_pct": round(cv,    2),
        "min":    round(sorted_l[0],    4),
        "max":    round(sorted_l[-1],   4),
    }

def save_results(latencies, stats):
    ts = datetime.now().strftime("%Y%m%d_%H%M%S")

    # CSV brut
    csv_path = f"ndb_latency_raw_{ts}.csv"
    with open(csv_path, 'w', newline='') as f:
        w = csv.writer(f)
        w.writerow(["trial_id", "latency_ms"])
        for i, l in enumerate(latencies):
            w.writerow([i + 1, round(l, 6)])
    print(f"Raw data  → {csv_path}")

    # JSON stats
    json_path = f"ndb_latency_stats_{ts}.json"
    with open(json_path, 'w') as f:
        json.dump(stats, f, indent=2)
    print(f"Stats     → {json_path}")

    return csv_path, json_path

def print_table(stats):
    print("\n" + "="*55)
    print("  NDB DataMemory — Write Latency Results")
    print("="*55)
    print(f"  N writes   : {stats['n']}")
    print(f"  Mean       : {stats['mean']:.4f} ms")
    print(f"  StdDev     : {stats['stdev']:.4f} ms")
    print(f"  CV         : {stats['cv_pct']:.2f} %")
    print(f"  P95        : {stats['p95']:.4f} ms")
    print(f"  P99        : {stats['p99']:.4f} ms")
    print(f"  Min        : {stats['min']:.4f} ms")
    print(f"  Max        : {stats['max']:.4f} ms")
    print("="*55)
    print("\n  Paper 4 reference (for comparison):")
    print("  ┌─────────────────┬──────────┬──────────┐")
    print("  │ System          │ Direct   │ Redis WB │")
    print("  ├─────────────────┼──────────┼──────────┤")
    print("  │ PostgreSQL      │  3.350ms │  0.759ms │")
    print("  │ MongoDB         │  0.563ms │  4.166ms │")
    print("  │ MySQL GR        │ 23.965ms │  5.392ms │")
    print("  │ CockroachDB     │ 25.644ms │  6.377ms │")
    print("  │ TiDB            │ 16.246ms │  5.553ms │")
    print("  │ NDB DataMemory  │  ???     │    ---   │")
    print("  └─────────────────┴──────────┴──────────┘")

def main():
    print("="*55)
    print("  Paper 5 — NDB DataMemory Latency Benchmark")
    print(f"  {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    print("="*55)

    conn = connect()
    print(f"Connected to NDB via {HOST}:{PORT}")

    setup(conn)
    latencies = run_benchmark(conn)
    conn.close()

    stats = compute_stats(latencies)
    print_table(stats)
    save_results(latencies, stats)
    print("\nBenchmark terminé ✓")

if __name__ == "__main__":
    main()
