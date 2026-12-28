# Chiến — baseline workload check, 28/12/2026

Over the verified TLS connection from EC2, `SELECT COUNT(*) FROM query_perf.bench_records` returned `1000000`.

Q2 filters `category_id=120`, dates in 2024, and groups by `status`. `EXPLAIN ANALYZE` results:

| State | Plan | Rows read | Total time in EXPLAIN ANALYZE |
|---|---|---:|---:|
| Baseline, ignoring `idx_bench_category_created_status_amount` | Table scan, temporary table aggregation | 1,000,000 | 544 ms |
| With index | Covering index range scan on `idx_bench_category_created_status_amount` | 1,000 | 5.68 ms |

These are one run per state on 28/12, not medians. The commands used `EXPLAIN ANALYZE`, so the grouped result rows were not printed; run the matching SELECT normally and compare outputs before finalizing the report.

`command -v sysbench` returned no path on EC2. Sysbench was not available and no package was installed during this session. A repeated SQL workload or another installed tool is still needed for throughput/concurrency measurements.

