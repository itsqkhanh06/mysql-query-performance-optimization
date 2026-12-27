USE query_perf;

-- Chạy trước khi tạo idx_bench_category_created_status_amount.
EXPLAIN ANALYZE
SELECT status, COUNT(*), SUM(amount)
FROM bench_records
WHERE category_id = 120
  AND created_at >= '2024-01-01'
  AND created_at < '2025-01-01'
GROUP BY status;
