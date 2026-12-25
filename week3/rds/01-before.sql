-- Week 3: exact Week 2 workload before adding a secondary index.
-- Run over verified TLS and save the complete terminal output.
USE query_perf;

SELECT COUNT(*) AS row_count FROM bench_records;

EXPLAIN ANALYZE
SELECT status, COUNT(*) AS row_count, SUM(amount) AS total_amount
FROM bench_records
WHERE account_id BETWEEN 120000 AND 140000
  AND created_at >= '2024-01-01 00:00:00'
  AND created_at <  '2025-01-01 00:00:00'
GROUP BY status
ORDER BY status;

-- Repeat the exact query five times and retain each measured result. Note cache state.
