#!/usr/bin/env python3
"""
Paper 5 — Benchmark RPO NDB DataMemory
Protocol: 500 writes at 100 writes/s, pod deletion at end
RPO = % of writes lost after failover (same as Paper 4)
"""

import mysql.connector
import subprocess
import time
import json
import csv
import threading
from datetime import datetime

# ── Config ──────────────────────────────────────────────
HOST        = '127.0.0.1'
PORT        = 3306
USER        = 'root'
PASSWORD    = ''
DATABASE    = 'benchmark'
N_WRITES    = 500
WRITE_RATE  = 100   # writes/s (same as Paper 4)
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
    print(f"  Pod {POD_NAME} deleted ✓")

def wait_pod_ready():
    print(f"  Waiting for {POD_NAME} to restart...", end='', flush=True)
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

def run_single_rpo_test(test_id):
    """Run one RPO test — returns rpo_pct"""
    conn = connect()
    cur  = conn.cursor()

    # Write N_WRITES at WRITE_RATE writes/s
    interval = 1.0 / WRITE_RATE
    written  = []
    print(f"  Writing {N_WRITES} records at {WRITE_RATE}/s...")

    for seq in range(1, N_WRITES + 1):
        t0 = time.perf_counter()
        try:
            cur.execute(
                "INSERT INTO bench_rpo (seq_id, payload) VALUES (%s, %s)",
                (seq, f"test_{test_id}_seq_{seq}")
            )
            written.append(seq)
        except Exception as e:
            print(f"  Write error at seq {seq}: {e}")
        # Rate limiting
        elapsed = time.perf_counter() - t0
        sleep   = interval - elapsed
        if sleep > 0:
            time.sleep(sleep)

    total_written = len(written)
    print(f"  {total_written} writes completed → deleting pod now...")

    # Delete pod immediately after writes
    t_delete = time.time()
    delete_pod()

    # Wait for recovery
    time.sleep(5)
    wait_pod_ready()
    time.sleep(3)

    # Count persisted records
    try:
        conn2 = connect()
        cur2  = conn2.cursor()
        cur2.execute(
            "SELECT COUNT(*) FROM bench_rpo WHERE seq_id BETWEEN 1 AND %s",
            (total_written,)
        )
        persisted = cur2.fetchone()[0]
        cur2.close()
        conn2.close()
    except Exception as e:
        print(f"  Count error: {e}")
        persisted = 0

    lost    = total_written - persisted
    rpo_pct = round((lost / total_written) * 100, 2) if total_written > 0 else 0

    print(f"  Written={total_written}, Persisted={persisted}, "
          f"Lost={lost}, RPO={rpo_pct}%")

    cur.close()
    conn.close()

    # Cleanup for next test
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
        "written":   total_written,
        "persisted": persisted,
        "lost":      lost,
        "rpo_pct":   rpo_pct,
        "t_delete":  round(t_delete, 2)
    }

def save_results(results):
    ts = datetime.now().strftime("%Y%m%d_%H%M%S")

    csv_path = f"ndb_rpo_raw_{ts}.csv"
    with open(csv_path, 'w', newline='') as f:
        w = csv.writer(f)
        w.writerow(["test_id","written","persisted","lost","rpo_pct"])
        for r in results:
            w.writerow([
                r["test_id"], r["written"],
                r["persisted"], r["lost"], r["rpo_pct"]
            ])
    print(f"Raw data → {csv_path}")

    json_path = f"ndb_rpo_stats_{ts}.json"
    with open(json_path, 'w') as f:
        json.dump(results, f, indent=2)
    print(f"Stats    → {json_path}")

def print_table(results):
    rpo_values = [r["rpo_pct"] for r in results]
    mean_rpo   = round(sum(rpo_values) / len(rpo_values), 2)
    min_rpo    = min(rpo_values)
    max_rpo    = max(rpo_values)

    print("\n" + "="*55)
    print("  NDB DataMemory — RPO Results")
    print("="*55)
    print(f"  N tests    : {len(results)}")
    print(f"  Mean RPO   : {mean_rpo:.2f} %")
    print(f"  Min RPO    : {min_rpo:.2f} %")
    print(f"  Max RPO    : {max_rpo:.2f} %")
    print("="*55)
    print("\n  Paper 4 reference (WB=100ms):")
    print("  ┌──────────────────────┬──────────┐")
    print("  │ System               │ RPO      │")
    print("  ├──────────────────────┼──────────┤")
    print("  │ PostgreSQL           │  24.4%   │")
    print("  │ MongoDB              │   2.4%   │")
    print("  │ MySQL GR             │  52.2%   │")
    print("  │ CockroachDB          │  40.2%   │")
    print("  │ Redis+PG+tmpfs       │   2.6%   │")
    print(f"  │ NDB DataMemory       │  {mean_rpo:>5.1f}%   │")
    print("  └──────────────────────┴──────────┘")

def main():
    print("="*55)
    print("  Paper 5 — NDB DataMemory RPO Benchmark")
    print(f"  Protocol: 500 writes at {WRITE_RATE}/s, pod-deletion")
    print(f"  {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    print("="*55)

    setup()
    results = []

    # Run 3 tests (same pattern as Paper 4 RPO validation)
    for i in range(1, 4):
        print(f"\n[Test {i}/3]")
        result = run_single_rpo_test(i)
        results.append(result)
        if i < 3:
            print("  Waiting 10s before next test...")
            time.sleep(10)

    print(f"\nCompleted {len(results)} RPO tests")
    print_table(results)
    save_results(results)
    print("\nBenchmark RPO terminé ✓")

if __name__ == "__main__":
    main()
