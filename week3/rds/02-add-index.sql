-- Week 3: one-time index creation after the unindexed baseline is saved.
-- Index order starts with the selective account range, then date; status and
-- amount make this workload covered by the secondary index.
USE query_perf;

SHOW INDEX FROM bench_records;

CREATE INDEX idx_bench_account_created_status_amount
    ON bench_records (account_id, created_at, status, amount);

SHOW INDEX FROM bench_records;
