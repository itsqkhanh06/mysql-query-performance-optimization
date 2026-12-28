# Chiến — baseline workload check, 28/12/2026

Over the verified TLS connection from EC2, `SELECT COUNT(*) FROM query_perf.bench_records` returned `1000000`.

Q2 filters `category_id=120`, dates in 2024, and groups by `status`. `EXPLAIN ANALYZE` results:

| State | Plan | Rows read | Total time in EXPLAIN ANALYZE |
|---|---|---:|---:|
| Baseline, ignoring `idx_bench_category_created_status_amount` | Table scan, temporary table aggregation | 1,000,000 | 544 ms |
| With index | Covering index range scan on `idx_bench_category_created_status_amount` | 1,000 | 5.68 ms |

The 544 ms and 5.68 ms values are the first run, not medians. A repeated run measured 346 ms for the forced table scan and 14.6 ms for the covering index range scan. These remain individual samples, not medians.

The grouped SELECT was then run normally with the index enabled and with `IGNORE INDEX` for the baseline. Both returned `status=0` and `SUM(amount)=496200.00`, confirming matching results for this filter. The repeated SQL comparison is a functional workload check; it does not provide concurrency or throughput figures.

The initial after-index plan was captured from AWS CloudShell with Chrome DevTools: [Q2 after-index screenshot](quytchin-q2-after-index-2026-12-28.png).

`command -v sysbench` returned no path on EC2. Sysbench was not available and no package was installed during this session. The repeated SQL workload above verifies the query path and matching output; a concurrency/throughput measurement is still outstanding.

