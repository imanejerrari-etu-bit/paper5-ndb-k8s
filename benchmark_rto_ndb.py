#!/usr/bin/env python3
"""
Paper 5 — Benchmark RTO NDB DataMemory
Protocol: n=50 pod-deletion tests (same as Paper 4)
RTO = time from pod deletion to first successful write
"""

import mysql.connector
import subprocess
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
N_TESTS     = 50
RECOVERY_INTERVAL = 8    # seconds between tests (same as Paper 4)
MAX_WAIT    = 60         # max seconds to wait for recovery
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
    cur.execute("DROP TABLE IF EXISTS bench_rto")
    cur.execute("""
        CREATE TABLE bench_rto (
            id      INT AUTO_INCREMENT PRIMARY KEY,
            payload VARCHAR(255) NOT NULL,
            ts      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ) ENGINE=NDBCLUSTER
    """)
    cur.close()
    conn.close()
    print("Table bench_rto créée (ENGINE=NDBCLUSTER)")

def delete_pod():
    """Delete ndb-data-0 pod (same as Paper 4 protocol)"""
    subprocess.run([
        'kubectl', 'delete', 'pod', POD_NAME,
        '-n', NAMESPACE,
        '--grace-period=0', '--force'
    ], capture_output=True)

def wait_for_recovery(t_delete):
    """Wait until first successful write — returns RTO in seconds"""
    payload = 'rto_test'
    deadline = t_delete + MAX_WAIT
    while time.time() < deadline:
        try:
            conn = connect()
            cur  = conn.cursor()
            cur.execute(
                "INSERT INTO bench_rto (payload) VALUES (%s)", (payload,)
            )
            cur.close()
            conn.close()
            rto = time.time() - t_delete
            return round(rto, 4)
        except Exception:
            time.sleep(0.1)
    return None  # timeout

def wait_pod_ready():
    """Wait until ndb-data-0 is Running again"""
    print(f"    Waiting for {POD_NAME} to restart...", end='', flush=True)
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

def compute_stats(rtos):
    sorted_r = sorted(rtos)
    n        = len(sorted_r)
    mean     = statistics.mean(sorted_r)
    stdev    = statistics.stdev(sorted_r)
    cv       = (stdev / mean) * 100
    p95      = sorted_r[int(n * 0.95)]

    # Bootstrap CI 95% (2000 iterations)
    import random
    boot_means = []
    for _ in range(2000):
        sample = [random.choice(rtos) for _ in range(n)]
        boot_means.append(statistics.mean(sample))
    boot_means.sort()
    ci_low  = round(boot_means[int(2000 * 0.025)], 4)
    ci_high = round(boot_means[int(2000 * 0.975)], 4)

    return {
        "n":       n,
        "mean":    round(mean,  4),
        "stdev":   round(stdev, 4),
        "cv_pct":  round(cv,    2),
        "p95":     round(p95,   4),
        "min":     round(sorted_r[0],  4),
        "max":     round(sorted_r[-1], 4),
        "ci_low":  ci_low,
        "ci_high": ci_high,
    }

def save_results(rtos, stats):
    ts = datetime.now().strftime("%Y%m%d_%H%M%S")

    csv_path = f"ndb_rto_raw_{ts}.csv"
    with open(csv_path, 'w', newline='') as f:
        w = csv.writer(f)
        w.writerow(["trial_id", "rto_s"])
        for i, r in enumerate(rtos):
            w.writerow([i + 1, r])
    print(f"Raw data → {csv_path}")

    json_path = f"ndb_rto_stats_{ts}.json"
    with open(json_path, 'w') as f:
        json.dump(stats, f, indent=2)
    print(f"Stats    → {json_path}")

def print_table(stats):
    print("\n" + "="*55)
    print("  NDB DataMemory — RTO Results (n=50)")
    print("="*55)
    print(f"  Mean       : {stats['mean']:.4f} s")
    print(f"  StdDev     : {stats['stdev']:.4f} s")
    print(f"  CV         : {stats['cv_pct']:.2f} %")
    print(f"  95% CI     : [{stats['ci_low']}, {stats['ci_high']}] s")
    print(f"  P95        : {stats['p95']:.4f} s")
    print(f"  Min        : {stats['min']:.4f} s")
    print(f"  Max        : {stats['max']:.4f} s")
    print("="*55)
    print("\n  Paper 4 reference (DB direct RTO):")
    print("  ┌─────────────────┬───────────┬──────────────┐")
    print("  │ System          │ Mean (s)  │ 95% CI       │")
    print("  ├─────────────────┼───────────┼──────────────┤")
    print("  │ PostgreSQL      │  11.269   │ [10.17,12.25]│")
    print("  │ MongoDB         │   2.918   │ [2.85, 2.98] │")
    print("  │ MySQL GR        │   6.355   │ [6.30, 6.41] │")
    print("  │ CockroachDB     │   2.553   │ [2.47, 2.62] │")
    print("  │ TiDB            │   3.206   │ [3.06, 3.35] │")
    print(f"  │ NDB DataMemory  │  {stats['mean']:>7.3f}   │ [{stats['ci_low']},{stats['ci_high']}]│")
    print("  └─────────────────┴───────────┴──────────────┘")

def main():
    print("="*55)
    print("  Paper 5 — NDB DataMemory RTO Benchmark")
    print(f"  Protocol: n={N_TESTS} pod-deletion tests")
    print(f"  {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    print("="*55)

    setup()
    rtos    = []
    timeout = 0

    for i in range(N_TESTS):
        print(f"\n[{i+1:02d}/{N_TESTS}] Deleting {POD_NAME}...")
        t_delete = time.time()
        delete_pod()

        rto = wait_for_recovery(t_delete)

        if rto is None:
            print(f"  TIMEOUT after {MAX_WAIT}s — skipping")
            timeout += 1
        else:
            rtos.append(rto)
            print(f"  RTO = {rto:.4f} s ✓")

        # Wait for pod to be ready before next test
        wait_pod_ready()
        time.sleep(RECOVERY_INTERVAL)

    print(f"\nCompleted: {len(rtos)}/{N_TESTS} valid, {timeout} timeouts")

    if len(rtos) >= 10:
        stats = compute_stats(rtos)
        print_table(stats)
        save_results(rtos, stats)
    else:
        print("Not enough valid measurements for statistics")

    print("\nBenchmark RTO terminé ✓")

if __name__ == "__main__":
    main()
