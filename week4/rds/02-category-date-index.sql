USE query_perf;

-- Chỉ chạy một lần sau khi kiểm tra index hiện tại.
ALTER TABLE bench_records
  ADD INDEX idx_bench_category_created_status_amount
    (category_id, created_at, status, amount);
