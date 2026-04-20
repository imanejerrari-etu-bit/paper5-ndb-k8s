#!/usr/bin/env python3
"""
Paper 5 — Benchmark RPO NDB DataMemory n=30
Protocol: 30 tests x 500 writes at 100 writes/s
JSS-grade statistical validation
"""

import mysql.connector
import subprocess
import time
import json
import csv
import statistics
import random
import math
from datetime import datetime

# ── Config ──────────────────────────────────────────────
HOST        = '127.0.0.1'
PORT        = 3306
USER        = 'root'
PASSWORD    = ''
DATABASE    = 'benchmark'
N_WRITES    = 500
WRITE_RATE  = 100
N_TESTS     = 30
POD_NAME    = 'ndb-data-0'
NAMESPACE   = 'paper5'
# ────────────────────────────────────────────────────────

def connect():
    return mysql.connector.connect(
        host=HOST, port=PORT,
        user=USER, password=PASSWORD,
        database=DATABASE,
        autocommit=True,
        connection_timeout=2
    )

def setup():
    conn = connect()
    cur  = conn.cursor()
    cur.execute("DROP TABLE IF EXISTS bench_rpo30")
    cur.execute("""
        CREATE TABLE bench_rpo30 (
            id      INT AUTO_INCREMENT PRIMARY KEY,
            seq_id  INT NOT NULL,
            payload VARCHAR(255) NOT NULL,
            ts      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ) ENGINE=NDBCLUSTER
    """)
    cur.close()
    conn.close()
    print("Table bench_rpo30 créée (ENGINE=NDBCLUSTER)")

def delete_pod():
    subprocess.run([
        'kubectl', 'delete', 'pod', POD_NAME,
        '-n', NAMESPACE,
        '--grace-period=0', '--force'
    ], capture_output=True)

def wait_pod_ready():
    print(f"  Waiting for {POD_NAME}...", end='', flush=True)
    for _ in range(120):
        result = subprocess.run([
            'kubectl', 'get', 'pod', POD_NAME,
            '-n', NAMESPACE,
            '--no-headers',
            '-o', 'custom-columns=STATUS:.status.phase'
        ], capture_output=True, text=True)
        if 'Running' in result.stdout:
            print(" Ready ✓")
            return True
        print('.', end='', flush=True)
        time.sleep(1)
    print(" TIMEOUT ✗")
    return False

def run_single_test(test_id):
    conn = connect()
    cur  = conn.cursor()
    interval = 1.0 / WRITE_RATE
    written  = 0

    print(f"  Writing {N_WRITES} records...", end='', flush=True)
    for seq in range(1, N_WRITES + 1):
        t0 = time.perf_counter()
        try:
            cur.execute(
                "INSERT INTO bench_rpo30 (seq_id, payload) VALUES (%s, %s)",
                (seq, f"t{test_id}_s{seq}")
            )
            written += 1
        except Exception:
            pass
        elapsed = time.perf_counter() - t0
        sleep   = interval - elapsed
        if sleep > 0:
            time.sleep(sleep)

    print(f" {written} written → deleting pod...")
    delete_pod()
    time.sleep(5)
    wait_pod_ready()
    time.sleep(3)

    # Count persisted
    try:
        conn2 = connect()
        cur2  = conn2.cursor()
        cur2.execute("SELECT COUNT(*) FROM bench_rpo30")
        persisted = cur2.fetchone()[0]
        cur2.close()
        conn2.close()
    except Exception:
        persisted = 0

    lost    = written - persisted
    rpo_pct = round((lost / written) * 100, 2) if written > 0 else 0
    print(f"  Written={written} Persisted={persisted} "
          f"Lost={lost} RPO={rpo_pct}%")

    cur.close()
    conn.close()

    # Cleanup for next test
    try:
        conn3 = connect()
        cur3  = conn3.cursor()
        cur3.execute("DELETE FROM bench_rpo30")
        cur3.close()
        conn3.close()
    except Exception:
        pass

    return {
        "test_id":   test_id,
        "written":   written,
        "persisted": persisted,
        "lost":      lost,
        "rpo_pct":   rpo_pct
    }

def bootstrap_ci(data, n_iter=2000, alpha=0.05):
    n = len(data)
    means = sorted(
        [sum(random.choices(data, k=n)) / n for _ in range(n_iter)]
    )
    return round(means[int(n_iter * alpha/2)], 4), \
           round(means[int(n_iter * (1-alpha/2))], 4)

def compute_stats(results):
    rpo_values = [r["rpo_pct"] for r in results]
    n          = len(rpo_values)
    mean       = round(statistics.mean(rpo_values), 4)
    stdev      = round(statistics.stdev(rpo_values), 4) if n > 1 else 0.0
    cv         = round((stdev / mean * 100), 2) if mean > 0 else 0.0
    ci_lo, ci_hi = bootstrap_ci(rpo_values)
    # Count zeros
    zeros      = sum(1 for v in rpo_values if v == 0.0)
    return {
        "n":          n,
        "mean":       mean,
        "stdev":      stdev,
        "cv_pct":     cv,
        "ci_low":     ci_lo,
        "ci_high":    ci_hi,
        "zeros":      zeros,
        "zero_pct":   round(zeros / n * 100, 1),
        "values":     rpo_values
    }

def save_results(results, stats):
    ts = datetime.now().strftime("%Y%m%d_%H%M%S")

    csv_path = f"ndb_rpo_n30_raw_{ts}.csv"
    with open(csv_path, 'w', newline='') as f:
        w = csv.writer(f)
        w.writerow(["test_id","written","persisted","lost","rpo_pct"])
        for r in results:
            w.writerow([r["test_id"], r["written"],
                        r["persisted"], r["lost"], r["rpo_pct"]])
    print(f"\nRaw data → {csv_path}")

    json_path = f"ndb_rpo_n30_stats_{ts}.json"
    with open(json_path, 'w') as f:
        json.dump({"results": results, "stats": stats}, f, indent=2)
    print(f"Stats    → {json_path}")

def print_table(stats):
    print("\n" + "="*60)
    print("  NDB DataMemory — RPO Results (n=30, JSS-grade)")
    print("="*60)
    print(f"  N tests      : {stats['n']}")
    print(f"  Mean RPO     : {stats['mean']:.4f} %")
    print(f"  StdDev       : {stats['stdev']:.4f} %")
    print(f"  CV           : {stats['cv_pct']:.2f} %")
    print(f"  95% CI       : [{stats['ci_low']}, {stats['ci_high']}] %")
    print(f"  Zero RPO     : {stats['zeros']}/{stats['n']} "
          f"({stats['zero_pct']}% of tests)")
    print(f"  All values   : {stats['values']}")
    print("="*60)
    print("\n  Paper 4 reference (WB=100ms):")
    print("  ┌──────────────────────┬────────┬─────────────┐")
    print("  │ System               │ RPO    │ n tests     │")
    print("  ├──────────────────────┼────────┼─────────────┤")
    print("  │ PostgreSQL  (P4)     │ 24.4%  │ n=500 writes│")
    print("  │ MongoDB     (P4)     │  2.4%  │ n=500 writes│")
    print("  │ MySQL GR    (P4)     │ 52.2%  │ n=500 writes│")
    print("  │ CockroachDB (P4)     │ 40.2%  │ n=500 writes│")
    print("  │ Redis+PG+tmpfs (P4)  │  2.6%  │ n=500 writes│")
    print(f"  │ NDB DataMemory       │ "
          f"{stats['mean']:>5.1f}% │ n={stats['n']} tests  │")
    print("  └──────────────────────┴────────┴─────────────┘")

def main():
    print("="*60)
    print("  Paper 5 — NDB DataMemory RPO Benchmark (n=30)")
    print(f"  Protocol: {N_TESTS} tests x {N_WRITES} writes @ {WRITE_RATE}/s")
    print(f"  Target: JSS-grade n>=30 validation")
    print(f"  {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    print("="*60)

    setup()
    results = []

    for i in range(1, N_TESTS + 1):
        print(f"\n[Test {i:02d}/{N_TESTS}]")
        result = run_single_test(i)
        results.append(result)
        # Progress summary every 10 tests
        if i % 10 == 0:
            current_mean = sum(r["rpo_pct"] for r in results) / len(results)
            print(f"\n  ── Progress: {i}/{N_TESTS} "
                  f"| Mean RPO so far: {current_mean:.2f}% ──\n")
        if i < N_TESTS:
            time.sleep(10)

    print(f"\nCompleted {len(results)}/{N_TESTS} tests")
    stats = compute_stats(results)
    print_table(stats)
    save_results(results, stats)
    print("\nBenchmark RPO n=30 terminé ✓")

if __name__ == "__main__":
    main()
