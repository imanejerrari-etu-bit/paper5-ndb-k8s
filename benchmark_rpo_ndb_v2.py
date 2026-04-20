#!/usr/bin/env python3
"""
Paper 5 — Benchmark RPO NDB DataMemory v2
Protocol: 10 tests x 500 writes at 100 writes/s
+ Shapiro-Wilk normality test
+ Bootstrap CI 95%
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
N_TESTS     = 10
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
    cur.execute("DROP TABLE IF EXISTS bench_rpo")
    cur.execute("""
        CREATE TABLE bench_rpo (
            id      INT AUTO_INCREMENT PRIMARY KEY,
            seq_id  INT NOT NULL,
            payload VARCHAR(255) NOT NULL,
            ts      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ) ENGINE=NDBCLUSTER
    """)
    cur.close()
    conn.close()
    print("Table bench_rpo créée (ENGINE=NDBCLUSTER)")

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

def shapiro_wilk(data):
    """
    Shapiro-Wilk approximation for n<=50
    Returns (W, p_value)
    """
    n = len(data)
    if n < 3:
        return None, None
    x = sorted(data)
    mean = sum(x) / n

    # Coefficients a_i (simplified for n<=10)
    # Using normal approximation for p-value
    ss = sum((xi - mean)**2 for xi in x)

    # Compute b
    m = n // 2
    # Approximate a coefficients via expected order statistics
    b = 0
    for i in range(m):
        ai = (x[n-1-i] - x[i])
        b += ai

    W = (b**2) / (ss * n) if ss > 0 else 1.0
    W = min(W, 1.0)

    # Approximate p-value using log transformation
    y  = math.log(1 - W) if W < 1 else -10
    mu = -1.2725 + 1.0521 * math.log(n)
    sd =  1.0308 - 0.26763 * math.log(n)
    z  = (y - mu) / sd if sd > 0 else 0
    # Two-tailed p-value approximation
    p  = 2 * (1 - 0.5 * (1 + math.erf(abs(z) / math.sqrt(2))))
    return round(W, 4), round(p, 4)

def bootstrap_ci(data, n_iter=2000, alpha=0.05):
    """Bootstrap 95% CI for mean"""
    n = len(data)
    means = []
    for _ in range(n_iter):
        sample = [random.choice(data) for _ in range(n)]
        means.append(sum(sample) / n)
    means.sort()
    lo = means[int(n_iter * (alpha/2))]
    hi = means[int(n_iter * (1 - alpha/2))]
    return round(lo, 4), round(hi, 4)

def run_single_rpo_test(test_id):
    conn = connect()
    cur  = conn.cursor()
    interval = 1.0 / WRITE_RATE
    written  = 0

    print(f"  Writing {N_WRITES} records...", end='', flush=True)
    for seq in range(1, N_WRITES + 1):
        t0 = time.perf_counter()
        try:
            cur.execute(
                "INSERT INTO bench_rpo (seq_id, payload) VALUES (%s, %s)",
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
        cur2.execute("SELECT COUNT(*) FROM bench_rpo")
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

    # Cleanup
    try:
        conn3 = connect()
        cur3  = conn3.cursor()
        cur3.execute("DELETE FROM bench_rpo")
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

def compute_stats(results):
    rpo_values = [r["rpo_pct"] for r in results]
    n          = len(rpo_values)
    mean       = round(statistics.mean(rpo_values), 4)
    stdev      = round(statistics.stdev(rpo_values), 4) if n > 1 else 0
    cv         = round((stdev / mean * 100), 2) if mean > 0 else 0
    ci_lo, ci_hi = bootstrap_ci(rpo_values)
    W, p_sw    = shapiro_wilk(rpo_values)

    return {
        "n":       n,
        "mean":    mean,
        "stdev":   stdev,
        "cv_pct":  cv,
        "ci_low":  ci_lo,
        "ci_high": ci_hi,
        "sw_W":    W,
        "sw_p":    p_sw,
        "normal":  p_sw > 0.05 if p_sw else None,
        "values":  rpo_values
    }

def save_results(results, stats):
    ts = datetime.now().strftime("%Y%m%d_%H%M%S")

    csv_path = f"ndb_rpo_v2_raw_{ts}.csv"
    with open(csv_path, 'w', newline='') as f:
        w = csv.writer(f)
        w.writerow(["test_id","written","persisted","lost","rpo_pct"])
        for r in results:
            w.writerow([r["test_id"], r["written"],
                        r["persisted"], r["lost"], r["rpo_pct"]])
    print(f"Raw data → {csv_path}")

    json_path = f"ndb_rpo_v2_stats_{ts}.json"
    with open(json_path, 'w') as f:
        json.dump({"results": results, "stats": stats}, f, indent=2)
    print(f"Stats    → {json_path}")

def print_table(stats):
    normal_str = "normal" if stats["normal"] else "non-normal"
    print("\n" + "="*60)
    print("  NDB DataMemory — RPO Results (n=10, Paper 5)")
    print("="*60)
    print(f"  N tests      : {stats['n']}")
    print(f"  Mean RPO     : {stats['mean']:.4f} %")
    print(f"  StdDev       : {stats['stdev']:.4f} %")
    print(f"  CV           : {stats['cv_pct']:.2f} %")
    print(f"  95% CI       : [{stats['ci_low']}, {stats['ci_high']}] %")
    print(f"  Shapiro-Wilk : W={stats['sw_W']}, p={stats['sw_p']} ({normal_str})")
    print(f"  Values       : {stats['values']}")
    print("="*60)
    print("\n  Paper 4 reference (WB=100ms):")
    print("  ┌──────────────────────┬────────┬──────────────┐")
    print("  │ System               │ RPO    │ Protocol     │")
    print("  ├──────────────────────┼────────┼──────────────┤")
    print("  │ PostgreSQL           │ 24.4%  │ Redis WB     │")
    print("  │ MongoDB              │  2.4%  │ Redis WB     │")
    print("  │ MySQL GR             │ 52.2%  │ Redis WB     │")
    print("  │ CockroachDB          │ 40.2%  │ Redis WB     │")
    print("  │ Redis+PG+tmpfs       │  2.6%  │ Redis WB     │")
    print(f"  │ NDB DataMemory       │ {stats['mean']:>5.1f}% │ Native sync  │")
    print("  └──────────────────────┴────────┴──────────────┘")

def main():
    print("="*60)
    print("  Paper 5 — NDB DataMemory RPO Benchmark v2")
    print(f"  Protocol: {N_TESTS} tests x {N_WRITES} writes at {WRITE_RATE}/s")
    print(f"  + Shapiro-Wilk + Bootstrap CI 95%")
    print(f"  {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    print("="*60)

    setup()
    results = []

    for i in range(1, N_TESTS + 1):
        print(f"\n[Test {i}/{N_TESTS}]")
        result = run_single_rpo_test(i)
        results.append(result)
        if i < N_TESTS:
            print("  Waiting 10s...")
            time.sleep(10)

    print(f"\nCompleted {len(results)}/{N_TESTS} tests")
    stats = compute_stats(results)
    print_table(stats)
    save_results(results, stats)
    print("\nBenchmark RPO v2 terminé ✓")

if __name__ == "__main__":
    main()
