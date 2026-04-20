#!/usr/bin/env python3
"""
Paper 5 — Benchmark Throughput NDB DataMemory n=10 runs
JSS-grade: 10 runs per concurrency level
"""

import mysql.connector
import threading
import time
import json
import csv
import statistics
from datetime import datetime

HOST              = '127.0.0.1'
PORT              = 3306
USER              = 'root'
PASSWORD          = ''
DATABASE          = 'benchmark'
WRITES_PER_CLIENT = 1000
CLIENT_COUNTS     = [1, 5, 10, 20, 50]
N_RUNS            = 10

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
    cur.execute("DROP TABLE IF EXISTS bench_tp10")
    cur.execute("""
        CREATE TABLE bench_tp10 (
            id      INT AUTO_INCREMENT PRIMARY KEY,
            payload VARCHAR(255) NOT NULL,
            ts      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ) ENGINE=NDBCLUSTER
    """)
    cur.close()
    conn.close()
    print("Table bench_tp10 créée\n")

def worker(client_id, n_writes, results, errors):
    try:
        conn = connect()
        cur  = conn.cursor()
        t0   = time.perf_counter()
        for i in range(n_writes):
            cur.execute(
                "INSERT INTO bench_tp10 (payload) VALUES (%s)",
                (f"c{client_id}_w{i}",)
            )
        elapsed = time.perf_counter() - t0
        cur.close()
        conn.close()
        results[client_id] = round(n_writes / elapsed, 2)
    except Exception as e:
        errors[client_id] = str(e)

def run_concurrent_test(n_clients):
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
    for t in threads:
        t.start()
    for t in threads:
        t.join()
    t_total      = time.perf_counter() - t_start
    total_writes = n_clients * WRITES_PER_CLIENT
    return round(total_writes / t_total, 2), len(errors)

def save_results(all_results, summary):
    ts = datetime.now().strftime("%Y%m%d_%H%M%S")

    csv_path = f"ndb_throughput_n10_raw_{ts}.csv"
    with open(csv_path, 'w', newline='') as f:
        w = csv.writer(f)
        w.writerow(["n_clients","run","total_wps"])
        for clients, runs in all_results.items():
            for i, wps in enumerate(runs):
                w.writerow([clients, i+1, wps])
    print(f"Raw data → {csv_path}")

    json_path = f"ndb_throughput_n10_stats_{ts}.json"
    with open(json_path, 'w') as f:
        json.dump({"summary": summary}, f, indent=2)
    print(f"Stats    → {json_path}")

def print_table(summary):
    print("\n" + "="*70)
    print("  NDB DataMemory — Throughput (n=10 runs, JSS-grade)")
    print("="*70)
    print(f"  {'Clients':>8} │ {'Mean(w/s)':>10} │ {'SD':>8} │"
          f" {'CV%':>6} │ {'95%CI':>18} │ {'vs PG':>8}")
    print(f"  {'─'*8}─┼─{'─'*10}─┼─{'─'*8}─┼─"
          f"{'─'*6}─┼─{'─'*18}─┼─{'─'*8}")
    p4_pg = {1:181, 5:410, 10:579, 20:1700, 50:540}
    for clients, s in summary.items():
        pg      = p4_pg.get(clients, '---')
        speedup = round(s['mean'] / pg, 2) if isinstance(pg, int) else '---'
        print(f"  {clients:>8} │ {s['mean']:>10.1f} │ "
              f"{s['sd']:>8.1f} │ {s['cv']:>6.1f} │ "
              f"[{s['ci_low']:>7.1f},{s['ci_high']:>7.1f}] │ "
              f"{str(speedup):>7}×")
    print("="*70)
    print("\n  Paper 4 reference:")
    print("  ┌─────────┬────────────┬────────────┬──────────────┐")
    print("  │ Clients │ Redis (w/s)│ PG (w/s)   │ NDB (w/s)    │")
    print("  ├─────────┼────────────┼────────────┼──────────────┤")
    p4_redis = {1:1215, 5:1203, 10:1556, 20:1069, 50:996}
    for clients, s in summary.items():
        redis = p4_redis.get(clients, '---')
        pg    = p4_pg.get(clients, '---')
        print(f"  │ {clients:>7} │ {str(redis):>10} │ "
              f"{str(pg):>10} │ {s['mean']:>12.1f} │")
    print("  └─────────┴────────────┴────────────┴──────────────┘")

def main():
    print("="*70)
    print("  Paper 5 — NDB Throughput Benchmark (n=10 runs, JSS-grade)")
    print(f"  Protocol: {CLIENT_COUNTS} clients × "
          f"{WRITES_PER_CLIENT} writes × {N_RUNS} runs")
    print(f"  {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    print("="*70)

    setup()
    all_results = {}
    summary     = {}

    for n_clients in CLIENT_COUNTS:
        print(f"\n[{n_clients} concurrent clients — {N_RUNS} runs]")
        runs = []
        for run in range(N_RUNS):
            wps, errs = run_concurrent_test(n_clients)
            runs.append(wps)
            status = '✓' if errs == 0 else f'⚠ {errs} errors'
            print(f"  Run {run+1:02d}/{N_RUNS}: {wps:>8.1f} w/s {status}")
            time.sleep(1)

        n   = len(runs)
        mn  = statistics.mean(runs)
        sd  = statistics.stdev(runs) if n > 1 else 0
        cv  = round(sd / mn * 100, 1) if mn > 0 else 0
        # Bootstrap CI
        boot = sorted([
            statistics.mean(
                [runs[int(len(runs)*__import__('random').random())]
                 for _ in range(n)]
            ) for _ in range(2000)
        ])
        ci_lo = round(boot[50],  1)
        ci_hi = round(boot[1950], 1)

        summary[n_clients] = {
            "mean":    round(mn, 1),
            "sd":      round(sd, 1),
            "cv":      cv,
            "ci_low":  ci_lo,
            "ci_high": ci_hi,
            "n":       n
        }
        all_results[n_clients] = runs
        print(f"  → Mean={mn:.1f} SD={sd:.1f} CV={cv:.1f}%"
              f" CI=[{ci_lo:.1f},{ci_hi:.1f}]")

    print_table(summary)
    save_results(all_results, summary)
    print("\nBenchmark Throughput n=10 terminé ✓")

if __name__ == "__main__":
    main()
