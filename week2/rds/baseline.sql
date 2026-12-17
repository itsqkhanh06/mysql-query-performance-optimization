USE query_perf;

SELECT 1 AS connection_check;

-- Unindexed baseline query; EXPLAIN ANALYZE reports the measured execution time.
EXPLAIN ANALYZE
SELECT status, COUNT(*) AS row_count, SUM(amount) AS total_amount
FROM bench_records
WHERE account_id BETWEEN 120000 AND 140000
  AND created_at >= '2024-01-01 00:00:00'
  AND created_at <  '2025-01-01 00:00:00'
GROUP BY status
ORDER BY status;

-- Deliberately exceed the configured 1-second threshold to produce a slow log entry.
SELECT SLEEP(1.2) AS slow_log_probe;
