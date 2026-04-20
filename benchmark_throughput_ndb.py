#!/usr/bin/env python3
"""
Paper 5 — Benchmark Throughput NDB DataMemory
Protocol: 1,5,10,20,50 concurrent clients x 1000 writes each
Same as Paper 4 stress test protocol
"""

import mysql.connector
import threading
import time
import json
import csv
import statistics
from datetime import datetime

# ── Config ──────────────────────────────────────────────
HOST        = '127.0.0.1'
PORT        = 3306
USER        = 'root'
PASSWORD    = ''
DATABASE    = 'benchmark'
WRITES_PER_CLIENT = 1000
CLIENT_COUNTS     = [1, 5, 10, 20, 50]
N_RUNS            = 3   # runs per client count for stability
# ────────────────────────────────────────────────────────

def connect():
    return mysql.connector.connect(
        host=HOST, port=PORT,
        user=USER, password=PASSWORD,
        database=DATABASE,
        autocommit=True,
        connection_timeout=5
    )

def setup():
    conn = connect()
    cur  = conn.cursor()
    cur.execute("DROP TABLE IF EXISTS bench_throughput")
    cur.execute("""
        CREATE TABLE bench_throughput (
            id      INT AUTO_INCREMENT PRIMARY KEY,
            payload VARCHAR(255) NOT NULL,
            ts      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ) ENGINE=NDBCLUSTER
    """)
    cur.close()
    conn.close()
    print("Table bench_throughput créée (ENGINE=NDBCLUSTER)\n")

def worker(client_id, n_writes, results, errors):
    """Single client worker thread"""
    try:
        conn = connect()
        cur  = conn.cursor()
        t0   = time.perf_counter()
        for i in range(n_writes):
            cur.execute(
                "INSERT INTO bench_throughput (payload) VALUES (%s)",
                (f"client_{client_id}_write_{i}",)
            )
        t1 = time.perf_counter()
        cur.close()
        conn.close()
        elapsed = t1 - t0
        results[client_id] = {
            "writes":  n_writes,
            "elapsed": round(elapsed, 4),
            "wps":     round(n_writes / elapsed, 2)
        }
    except Exception as e:
        errors[client_id] = str(e)

def run_concurrent_test(n_clients):
    """Run n_clients concurrent writers"""
    threads = []
    results = {}
    errors  = {}

    t_start = time.perf_counter()
    for i in range(n_clients):
        t = threading.Thread(
            target=worker,
            args=(i, WRITES_PER_CLIENT, results, errors)
        )
        threads.append(t)

    # Start all threads simultaneously
    for t in threads:
        t.start()
    for t in threads:
        t.join()

    t_total = time.perf_counter() - t_start

    total_writes = sum(r["writes"] for r in results.values())
    total_wps    = round(total_writes / t_total, 2)

    return {
        "n_clients":    n_clients,
        "total_writes": total_writes,
        "elapsed":      round(t_total, 4),
        "total_wps":    total_wps,
        "errors":       len(errors)
    }

def save_results(all_results):
    ts = datetime.now().strftime("%Y%m%d_%H%M%S")

    csv_path = f"ndb_throughput_raw_{ts}.csv"
    with open(csv_path, 'w', newline='') as f:
        w = csv.writer(f)
        w.writerow(["n_clients","run","total_writes","elapsed_s","total_wps","errors"])
        for clients, runs in all_results.items():
            for run_id, r in enumerate(runs):
                w.writerow([
                    clients, run_id+1,
                    r["total_writes"], r["elapsed"],
                    r["total_wps"], r["errors"]
                ])
    print(f"\nRaw data → {csv_path}")

    json_path = f"ndb_throughput_stats_{ts}.json"
    with open(json_path, 'w') as f:
        json.dump(all_results, f, indent=2)
    print(f"Stats    → {json_path}")

def print_table(summary):
    print("\n" + "="*65)
    print("  NDB DataMemory — Throughput Results")
    print("="*65)
    print(f"  {'Clients':>8} │ {'Mean (w/s)':>12} │ {'SD':>8} │ {'Speedup vs PG':>14}")
    print(f"  {'─'*8}─┼─{'─'*12}─┼─{'─'*8}─┼─{'─'*14}")
    pg_baseline = 252  # from Paper 4
    for clients, stats in summary.items():
        speedup = round(stats["mean_wps"] / pg_baseline, 2)
        print(f"  {clients:>8} │ {stats['mean_wps']:>12.1f} │ "
              f"{stats['sd_wps']:>8.1f} │ {speedup:>13.2f}×")
    print("="*65)
    print("\n  Paper 4 reference (in-cluster):")
    print("  ┌─────────┬────────────┬────────────┬──────────────┐")
    print("  │ Clients │ Redis (w/s)│ PG (w/s)   │ NDB (w/s)    │")
    print("  ├─────────┼────────────┼────────────┼──────────────┤")
    p4_redis = {1:1215, 5:1203, 10:1556, 20:1069, 50:996}
    p4_pg    = {1:181,  5:410,  10:579,  20:1700, 50:540}
    for clients, stats in summary.items():
        redis = p4_redis.get(clients, '---')
        pg    = p4_pg.get(clients, '---')
        print(f"  │ {clients:>7} │ {str(redis):>10} │ {str(pg):>10} │ "
              f"{stats['mean_wps']:>12.1f} │")
    print("  └─────────┴────────────┴────────────┴──────────────┘")

def main():
    print("="*65)
    print("  Paper 5 — NDB DataMemory Throughput Benchmark")
    print(f"  Protocol: {CLIENT_COUNTS} clients x {WRITES_PER_CLIENT} writes x {N_RUNS} runs")
    print(f"  {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    print("="*65)

    setup()
    all_results = {}
    summary     = {}

    for n_clients in CLIENT_COUNTS:
        print(f"\n[{n_clients} concurrent clients]")
        runs = []
        for run in range(N_RUNS):
            print(f"  Run {run+1}/{N_RUNS}...", end='', flush=True)
            result = run_concurrent_test(n_clients)
            runs.append(result)
            print(f" {result['total_wps']:.0f} w/s "
                  f"({'✓' if result['errors']==0 else f'⚠ {result[chr(101)+chr(114)+chr(114)+chr(111)+chr(114)+chr(115)]} errors'})")
            time.sleep(2)

        wps_list = [r["total_wps"] for r in runs]
        summary[n_clients] = {
            "mean_wps": round(statistics.mean(wps_list), 2),
            "sd_wps":   round(statistics.stdev(wps_list) if len(wps_list)>1 else 0, 2),
            "runs":     len(runs)
        }
        all_results[n_clients] = runs

    print_table(summary)
    save_results(all_results)
    print("\nBenchmark Throughput terminé ✓")

if __name__ == "__main__":
    main()
