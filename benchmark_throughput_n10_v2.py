#!/usr/bin/env python3
"""
Paper 5 — Throughput NDB DataMemory n=10 runs CORRECTED
Fix: threading.Barrier pour synchronisation réelle
Fix: mesure wall-clock time correcte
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
WRITES_PER_CLIENT = 500
CLIENT_COUNTS     = [1, 5, 10, 20, 50]
N_RUNS            = 10

def connect():
    return mysql.connector.connect(
        host=HOST, port=PORT,
        user=USER, password=PASSWORD,
        database=DATABASE,
        autocommit=True,
        connection_timeout=10
    )

def setup():
    conn = connect()
    cur  = conn.cursor()
    cur.execute("DROP TABLE IF EXISTS bench_tp_v2")
    cur.execute("""
        CREATE TABLE bench_tp_v2 (
            id      INT AUTO_INCREMENT PRIMARY KEY,
            payload VARCHAR(255) NOT NULL,
            ts      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ) ENGINE=NDBCLUSTER
    """)
    cur.close()
    conn.close()
    print("Table bench_tp_v2 créée ✓\n")

def worker(client_id, n_writes, barrier, t_start_ref, results, errors):
    """
    Worker thread:
    1. Pre-connect before barrier
    2. Wait at barrier (all threads start simultaneously)
    3. Write n_writes rows
    4. Record completion time
    """
    try:
        conn = connect()
        cur  = conn.cursor()
        payload = f"client_{client_id}_data"

        # Wait for all threads to be ready
        barrier.wait()

        # All threads start simultaneously here
        t0 = time.perf_counter()
        for i in range(n_writes):
            cur.execute(
                "INSERT INTO bench_tp_v2 (payload) VALUES (%s)",
                (f"{payload}_{i}",)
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
        print(f"  Thread {client_id} error: {e}")

def run_concurrent_test(n_clients):
    """
    Run n_clients concurrent writers with barrier synchronization.
    Returns total_wps based on wall-clock time.
    """
    barrier  = threading.Barrier(n_clients + 1)
    results  = {}
    errors   = {}
    threads  = []

    # Pre-create all threads and connections
    for i in range(n_clients):
        t = threading.Thread(
            target=worker,
            args=(i, WRITES_PER_CLIENT, barrier,
                  None, results, errors)
        )
        threads.append(t)

    # Start all threads (they will block at barrier)
    for t in threads:
        t.start()

    # Main thread waits at barrier too
    # This ensures all workers are connected before timing starts
    barrier.wait()
    t_wall_start = time.perf_counter()

    # Wait for all to complete
    for t in threads:
        t.join()
    t_wall = time.perf_counter() - t_wall_start

    total_writes  = len(results) * WRITES_PER_CLIENT
    total_wps     = round(total_writes / t_wall, 2)

    return {
        "n_clients":   n_clients,
        "total_wps":   total_wps,
        "wall_time":   round(t_wall, 3),
        "total_writes":total_writes,
        "errors":      len(errors),
        "thread_wps":  [r["wps"] for r in results.values()]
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

    csv_path = f"ndb_tp_v2_raw_{ts}.csv"
    with open(csv_path, 'w', newline='') as f:
        w = csv.writer(f)
        w.writerow(["n_clients","run","total_wps","wall_time_s","errors"])
        for clients, runs in all_results.items():
            for i, r in enumerate(runs):
                w.writerow([clients, i+1,
                            r["total_wps"], r["wall_time"],
                            r["errors"]])
    print(f"\nRaw data → {csv_path}")

    json_path = f"ndb_tp_v2_stats_{ts}.json"
    with open(json_path, 'w') as f:
        json.dump({"summary": {str(k): v
                               for k,v in summary.items()}},
                  f, indent=2)
    print(f"Stats    → {json_path}")

def print_table(summary):
    print("\n" + "="*72)
    print("  NDB DataMemory — Throughput (n=10 runs, barrier-synchronized)")
    print("="*72)
    print(f"  {'Clients':>8} │ {'Mean(w/s)':>10} │ {'SD':>7} │"
          f" {'CV%':>5} │ {'95% CI':>20}")
    print(f"  {'─'*8}─┼─{'─'*10}─┼─{'─'*7}─┼─{'─'*5}─┼─{'─'*20}")
    for clients, s in summary.items():
        print(f"  {clients:>8} │ {s['mean']:>10.1f} │ "
              f"{s['sd']:>7.1f} │ {s['cv']:>5.1f} │ "
              f"[{s['ci_low']:>8.1f}, {s['ci_high']:>8.1f}]")
    print("="*72)
    print("\n  Comparison with Paper 4:")
    print("  ┌─────────┬────────────┬────────────┬──────────────┐")
    print("  │ Clients │ Redis (w/s)│ PG (w/s)   │ NDB (w/s)    │")
    print("  ├─────────┼────────────┼────────────┼──────────────┤")
    p4_redis = {1:1215, 5:1203, 10:1556, 20:1069, 50:996}
    p4_pg    = {1:181,  5:410,  10:579,  20:1700, 50:540}
    for clients, s in summary.items():
        redis = p4_redis.get(clients, '---')
        pg    = p4_pg.get(clients, '---')
        print(f"  │ {clients:>7} │ {str(redis):>10} │ "
              f"{str(pg):>10} │ {s['mean']:>12.1f} │")
    print("  └─────────┴────────────┴────────────┴──────────────┘")

def main():
    print("="*72)
    print("  Paper 5 — NDB Throughput Benchmark v2 (barrier-synchronized)")
    print(f"  Protocol: {CLIENT_COUNTS} clients × "
          f"{WRITES_PER_CLIENT} writes × {N_RUNS} runs")
    print(f"  {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    print("="*72)

    setup()
    all_results = {}
    summary     = {}

    for n_clients in CLIENT_COUNTS:
        print(f"\n[{n_clients} concurrent clients — {N_RUNS} runs]")
        runs = []
        for run in range(N_RUNS):
            result = run_concurrent_test(n_clients)
            runs.append(result)
            status = '✓' if result["errors"] == 0 \
                     else f"⚠ {result['errors']} errors"
            print(f"  Run {run+1:02d}/{N_RUNS}: "
                  f"{result['total_wps']:>8.1f} w/s  "
                  f"wall={result['wall_time']:.2f}s  {status}")
            time.sleep(2)

        wps_list = [r["total_wps"] for r in runs]
        mn       = statistics.mean(wps_list)
        sd       = statistics.stdev(wps_list) if len(wps_list) > 1 else 0
        cv       = round(sd / mn * 100, 1) if mn > 0 else 0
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
        print(f"  → Mean={mn:.1f} SD={sd:.1f} "
              f"CV={cv:.1f}% CI=[{ci_lo:.1f},{ci_hi:.1f}]")

    print_table(summary)
    save_results(all_results, summary)
    print("\nBenchmark Throughput v2 terminé ✓")

if __name__ == "__main__":
    main()
