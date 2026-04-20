#!/usr/bin/env python3
"""
Paper 5 — Throughput NDB DataMemory FINAL
Clients: 1,5,10,20 (50 excluded: NDB config limit)
Writes: 200 per client (NDB concurrent ops limit)
n=10 runs, barrier-synchronized
"""

import mysql.connector
import threading
import time
import json
import csv
import statistics
import random
from datetime import datetime

HOST              = '127.0.0.1'
PORT              = 3306
USER              = 'root'
PASSWORD          = ''
DATABASE          = 'benchmark'
WRITES_PER_CLIENT = 200
CLIENT_COUNTS     = [1, 5, 10, 20]
N_RUNS            = 10

def connect():
    return mysql.connector.connect(
        host=HOST, port=PORT,
        user=USER, password=PASSWORD,
        database=DATABASE,
        autocommit=True,
        connection_timeout=30
    )

def setup():
    conn = connect()
    cur  = conn.cursor()
    cur.execute("DROP TABLE IF EXISTS bench_tp_final")
    cur.execute("""
        CREATE TABLE bench_tp_final (
            id      INT AUTO_INCREMENT PRIMARY KEY,
            payload VARCHAR(255) NOT NULL,
            ts      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ) ENGINE=NDBCLUSTER
    """)
    cur.close()
    conn.close()
    print("Table bench_tp_final créée ✓\n")

def worker(client_id, n_writes, barrier, results, errors):
    try:
        conn = connect()
        cur  = conn.cursor()
        barrier.wait()
        t0 = time.perf_counter()
        for i in range(n_writes):
            cur.execute(
                "INSERT INTO bench_tp_final (payload) VALUES (%s)",
                (f"c{client_id}_{i}",)
            )
        t1 = time.perf_counter()
        cur.close()
        conn.close()
        elapsed = t1 - t0
        results[client_id] = {
            "writes":  n_writes,
            "elapsed": elapsed,
            "wps":     round(n_writes / elapsed, 2)
        }
    except Exception as e:
        errors[client_id] = str(e)

def run_test(n_clients):
    barrier = threading.Barrier(n_clients + 1)
    results = {}
    errors  = {}
    threads = [
        threading.Thread(
            target=worker,
            args=(i, WRITES_PER_CLIENT, barrier, results, errors)
        ) for i in range(n_clients)
    ]
    for t in threads:
        t.start()
    barrier.wait()
    t_start = time.perf_counter()
    for t in threads:
        t.join()
    t_wall = time.perf_counter() - t_start

    total_writes = len(results) * WRITES_PER_CLIENT
    total_wps    = round(total_writes / t_wall, 2) if t_wall > 0 else 0

    return {
        "total_wps":    total_wps,
        "wall_time":    round(t_wall, 3),
        "total_writes": total_writes,
        "errors":       len(errors)
    }

def bootstrap_ci(data, n_iter=2000):
    n     = len(data)
    means = sorted([
        statistics.mean(random.choices(data, k=n))
        for _ in range(n_iter)
    ])
    return round(means[50], 1), round(means[1950], 1)

def save_results(all_results, summary):
    ts = datetime.now().strftime("%Y%m%d_%H%M%S")
    csv_path = f"ndb_tp_final_raw_{ts}.csv"
    with open(csv_path, 'w', newline='') as f:
        w = csv.writer(f)
        w.writerow(["n_clients","run","total_wps","wall_time_s"])
        for clients, runs in all_results.items():
            for i, r in enumerate(runs):
                w.writerow([clients, i+1,
                            r["total_wps"], r["wall_time"]])
    json_path = f"ndb_tp_final_stats_{ts}.json"
    with open(json_path, 'w') as f:
        json.dump({"summary": {str(k): v
                               for k, v in summary.items()}},
                  f, indent=2)
    print(f"Raw data → {csv_path}")
    print(f"Stats    → {json_path}")

def print_table(summary):
    print("\n" + "="*68)
    print("  NDB DataMemory — Throughput FINAL (n=10, barrier-sync)")
    print("="*68)
    print(f"  {'Clients':>8} │ {'Mean(w/s)':>10} │ {'SD':>7} │"
          f" {'CV%':>5} │ {'95% CI':>20}")
    print(f"  {'─'*8}─┼─{'─'*10}─┼─{'─'*7}─┼─{'─'*5}─┼─{'─'*20}")
    for clients, s in summary.items():
        print(f"  {clients:>8} │ {s['mean']:>10.1f} │ "
              f"{s['sd']:>7.1f} │ {s['cv']:>5.1f} │ "
              f"[{s['ci_low']:>8.1f}, {s['ci_high']:>8.1f}]")
    print("="*68)
    print("\n  Comparison Paper 4 (in-cluster):")
    print("  ┌─────────┬────────────┬────────────┬──────────────┐")
    print("  │ Clients │ Redis (w/s)│ PG (w/s)   │ NDB (w/s)    │")
    print("  ├─────────┼────────────┼────────────┼──────────────┤")
    p4 = {1:(1215,181), 5:(1203,410), 10:(1556,579), 20:(1069,1700)}
    for clients, s in summary.items():
        redis, pg = p4.get(clients, ('---','---'))
        print(f"  │ {clients:>7} │ {str(redis):>10} │ "
              f"{str(pg):>10} │ {s['mean']:>12.1f} │")
    print("  └─────────┴────────────┴────────────┴──────────────┘")
    print("\n  Note: 50-client test excluded — NDB config limit")
    print("  (MaxNoOfConcurrentOperations=10000, DataMemory=128MB)")

def main():
    print("="*68)
    print("  Paper 5 — NDB Throughput FINAL")
    print(f"  {CLIENT_COUNTS} clients × {WRITES_PER_CLIENT} writes × {N_RUNS} runs")
    print(f"  {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    print("="*68)

    setup()
    all_results = {}
    summary     = {}

    for n_clients in CLIENT_COUNTS:
        print(f"\n[{n_clients} clients — {N_RUNS} runs]")
        runs = []
        for run in range(N_RUNS):
            result = run_test(n_clients)
            runs.append(result)
            status = '✓' if result["errors"] == 0 \
                     else f"⚠ {result['errors']} err"
            print(f"  Run {run+1:02d}: "
                  f"{result['total_wps']:>7.1f} w/s  "
                  f"wall={result['wall_time']:.2f}s  {status}")
            time.sleep(1)

        wps_list     = [r["total_wps"] for r in runs]
        mn           = statistics.mean(wps_list)
        sd           = statistics.stdev(wps_list) if len(wps_list)>1 else 0
        cv           = round(sd/mn*100, 1) if mn > 0 else 0
        ci_lo, ci_hi = bootstrap_ci(wps_list)

        summary[n_clients] = {
            "mean":    round(mn, 1),
            "sd":      round(sd, 1),
            "cv":      cv,
            "ci_low":  ci_lo,
            "ci_high": ci_hi,
            "n":       len(runs)
        }
        all_results[n_clients] = runs
        print(f"  → Mean={mn:.1f} SD={sd:.1f} CV={cv:.1f}%")

    print_table(summary)
    save_results(all_results, summary)
    print("\nBenchmark Throughput FINAL terminé ✓")

if __name__ == "__main__":
    main()
