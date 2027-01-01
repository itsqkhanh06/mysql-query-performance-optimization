#!/usr/bin/env bash
set -eu
client=(mysql --defaults-file=/home/ec2-user/.my.cnf --comments -BN query_perf)
"${client[@]}" -e 'SELECT @@global.slow_query_log,@@global.long_query_time,@@session.long_query_time,@@global.log_output,COUNT(*) FROM bench_records'
run_query() {
  local id=$1 cond=$2 end=$3 start=$4 group=status agg='SUM(amount)' tail='GROUP BY status ORDER BY status' fields='status, COUNT(*),' indexes='idx_bench_account_created_status_amount,idx_bench_category_created_status_amount'
  case $id in
    02) indexes=idx_bench_category_created_status_amount; tail='GROUP BY status';;
    05) fields='COUNT(*),'; tail='';;
    06) fields='category_id, COUNT(*),'; tail='GROUP BY category_id ORDER BY category_id';;
    08) agg='AVG(amount)';;
  esac
  "${client[@]}" -e "SELECT /*FIT760R1_Q$id*/ $fields $agg FROM bench_records IGNORE INDEX ($indexes) WHERE $cond AND created_at >= '$start' AND created_at < '$end' $tail" >/dev/null
  echo "Q$id OK"
}
pids=()
while read -r id start end cond; do
  run_query "$id" "$cond" "$end" "$start" &
  pids+=("$!")
done <<'SQL'
01 2024-01-01 2025-01-01 account_id BETWEEN 120000 AND 140000
02 2024-01-01 2025-01-01 category_id=120
03 2024-01-01 2024-01-13 account_id=120000
04 2024-01-01 2024-01-13 account_id BETWEEN 210000 AND 229999
05 2024-01-01 2024-01-13 category_id=120
06 2024-01-01 2024-01-13 category_id BETWEEN 110 AND 119
07 2024-01-01 2024-01-05 category_id=100
08 2024-01-01 2024-01-13 account_id BETWEEN 400000 AND 409999
09 2024-01-05 2024-01-10 category_id=999
10 2024-01-01 2024-01-13 account_id BETWEEN 500000 AND 509999 AND status=2
SQL
for pid in "${pids[@]}"; do wait "$pid"; done
