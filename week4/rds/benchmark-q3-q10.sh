#!/usr/bin/env bash
set -euo pipefail

MYSQL=(mysql --defaults-extra-file=/home/ec2-user/.my.cnf
  --ssl-ca=/home/ec2-user/global-bundle.pem
  --ssl-verify-server-cert -D query_perf -N -B)

ACCOUNT_INDEX=idx_bench_account_created_status_amount
CATEGORY_INDEX=idx_bench_category_created_status_amount
JAN01='CAST(0x323032342D30312D3031 AS DATETIME)'
JAN05='CAST(0x323032342D30312D3035 AS DATETIME)'
JAN10='CAST(0x323032342D30312D3130 AS DATETIME)'
JAN13='CAST(0x323032342D30312D3133 AS DATETIME)'

run_query() {
  local id="$1" label="$2" index_name="$3" base_sql="$4" optimized_sql="$5"
  local mode sql run plan end_ms baseline_result optimized_result scan_line
  local before_plan after_plan before_median after_median
  local -a before_times=() after_times=()

  echo "BEGIN $id: $label"
  for mode in before after; do
    if [[ "$mode" == before ]]; then sql="$base_sql"; else sql="$optimized_sql"; fi
    for run in 1 2 3 4 5; do
      plan="$("${MYSQL[@]}" -e "EXPLAIN ANALYZE $sql")"
      if [[ "$plan" =~ actual[[:space:]]time=[0-9.]+\.\.([0-9.]+) ]]; then
        end_ms="${BASH_REMATCH[1]}"
      else
        echo "ERROR $id $mode run=$run: could not parse root iterator time" >&2
        printf '%s\n' "$plan" >&2
        return 1
      fi
      if [[ "$mode" == before ]]; then
        before_times+=("$end_ms")
        if [[ "$run" == 1 ]]; then
          scan_line="$(printf '%s' "$plan" | sed 's/\\n/\n/g' | grep -E 'Table scan on bench_records|index range scan on bench_records' | head -n 1 | sed 's/^[[:space:]]*//')"
          before_plan="$scan_line"
        fi
      else
        after_times+=("$end_ms")
        if [[ "$run" == 1 ]]; then
          scan_line="$(printf '%s' "$plan" | sed 's/\\n/\n/g' | grep -E 'Table scan on bench_records|index range scan on bench_records' | head -n 1 | sed 's/^[[:space:]]*//')"
          after_plan="$scan_line"
        fi
      fi
    done
  done

  before_median="$(printf '%s\n' "${before_times[@]}" | sort -n | sed -n '3p')"
  after_median="$(printf '%s\n' "${after_times[@]}" | sort -n | sed -n '3p')"
  printf 'SUMMARY %s before_ms=%s samples=%s plan=%s\n' "$id" "$before_median" "${before_times[*]}" "$before_plan"
  printf 'SUMMARY %s after_ms=%s samples=%s plan=%s\n' "$id" "$after_median" "${after_times[*]}" "$after_plan"

  baseline_result="$("${MYSQL[@]}" -e "$base_sql")"
  optimized_result="$("${MYSQL[@]}" -e "$optimized_sql")"
  if [[ "$baseline_result" == "$optimized_result" ]]; then
    printf 'RESULT_MATCH %s\n%s\n' "$id" "$baseline_result"
  else
    printf 'RESULT_MISMATCH %s\nbefore:\n%s\nafter:\n%s\n' "$id" "$baseline_result" "$optimized_result" >&2
    return 1
  fi
  echo "END $id index=$index_name"
}

run_query Q3 "account equality, date range, count and sum" "$ACCOUNT_INDEX" \
  "SELECT status, COUNT(*) AS row_count, SUM(amount) AS total_amount FROM bench_records IGNORE INDEX ($ACCOUNT_INDEX, $CATEGORY_INDEX) WHERE account_id=120000 AND created_at >= $JAN01 AND created_at < $JAN13 GROUP BY status ORDER BY status" \
  "SELECT status, COUNT(*) AS row_count, SUM(amount) AS total_amount FROM bench_records FORCE INDEX ($ACCOUNT_INDEX) WHERE account_id=120000 AND created_at >= $JAN01 AND created_at < $JAN13 GROUP BY status ORDER BY status"

run_query Q4 "account range, date range, grouped count and sum" "$ACCOUNT_INDEX" \
  "SELECT status, COUNT(*) AS row_count, SUM(amount) AS total_amount FROM bench_records IGNORE INDEX ($ACCOUNT_INDEX, $CATEGORY_INDEX) WHERE account_id BETWEEN 210000 AND 229999 AND created_at >= $JAN01 AND created_at < $JAN13 GROUP BY status ORDER BY status" \
  "SELECT status, COUNT(*) AS row_count, SUM(amount) AS total_amount FROM bench_records FORCE INDEX ($ACCOUNT_INDEX) WHERE account_id BETWEEN 210000 AND 229999 AND created_at >= $JAN01 AND created_at < $JAN13 GROUP BY status ORDER BY status"

run_query Q5 "category equality, date range, count and sum" "$CATEGORY_INDEX" \
  "SELECT COUNT(*) AS row_count, SUM(amount) AS total_amount FROM bench_records IGNORE INDEX ($ACCOUNT_INDEX, $CATEGORY_INDEX) WHERE category_id=120 AND created_at >= $JAN01 AND created_at < $JAN13" \
  "SELECT COUNT(*) AS row_count, SUM(amount) AS total_amount FROM bench_records FORCE INDEX ($CATEGORY_INDEX) WHERE category_id=120 AND created_at >= $JAN01 AND created_at < $JAN13"

run_query Q6 "category range, date range, grouped by category" "$CATEGORY_INDEX" \
  "SELECT category_id, COUNT(*) AS row_count, SUM(amount) AS total_amount FROM bench_records IGNORE INDEX ($ACCOUNT_INDEX, $CATEGORY_INDEX) WHERE category_id BETWEEN 110 AND 119 AND created_at >= $JAN01 AND created_at < $JAN13 GROUP BY category_id ORDER BY category_id" \
  "SELECT category_id, COUNT(*) AS row_count, SUM(amount) AS total_amount FROM bench_records FORCE INDEX ($CATEGORY_INDEX) WHERE category_id BETWEEN 110 AND 119 AND created_at >= $JAN01 AND created_at < $JAN13 GROUP BY category_id ORDER BY category_id"

run_query Q7 "category equality, short date window, grouped by status" "$CATEGORY_INDEX" \
  "SELECT status, COUNT(*) AS row_count, SUM(amount) AS total_amount FROM bench_records IGNORE INDEX ($ACCOUNT_INDEX, $CATEGORY_INDEX) WHERE category_id=100 AND created_at >= $JAN01 AND created_at < $JAN05 GROUP BY status ORDER BY status" \
  "SELECT status, COUNT(*) AS row_count, SUM(amount) AS total_amount FROM bench_records FORCE INDEX ($CATEGORY_INDEX) WHERE category_id=100 AND created_at >= $JAN01 AND created_at < $JAN05 GROUP BY status ORDER BY status"

run_query Q8 "account range, date range, grouped average" "$ACCOUNT_INDEX" \
  "SELECT status, COUNT(*) AS row_count, AVG(amount) AS average_amount FROM bench_records IGNORE INDEX ($ACCOUNT_INDEX, $CATEGORY_INDEX) WHERE account_id BETWEEN 400000 AND 409999 AND created_at >= $JAN01 AND created_at < $JAN13 GROUP BY status ORDER BY status" \
  "SELECT status, COUNT(*) AS row_count, AVG(amount) AS average_amount FROM bench_records FORCE INDEX ($ACCOUNT_INDEX) WHERE account_id BETWEEN 400000 AND 409999 AND created_at >= $JAN01 AND created_at < $JAN13 GROUP BY status ORDER BY status"

run_query Q9 "category equality, later short date window, grouped by status" "$CATEGORY_INDEX" \
  "SELECT status, COUNT(*) AS row_count, SUM(amount) AS total_amount FROM bench_records IGNORE INDEX ($ACCOUNT_INDEX, $CATEGORY_INDEX) WHERE category_id=999 AND created_at >= $JAN05 AND created_at < $JAN10 GROUP BY status ORDER BY status" \
  "SELECT status, COUNT(*) AS row_count, SUM(amount) AS total_amount FROM bench_records FORCE INDEX ($CATEGORY_INDEX) WHERE category_id=999 AND created_at >= $JAN05 AND created_at < $JAN10 GROUP BY status ORDER BY status"

run_query Q10 "account range with status filter, date range and aggregate" "$ACCOUNT_INDEX" \
  "SELECT status, COUNT(*) AS row_count, SUM(amount) AS total_amount FROM bench_records IGNORE INDEX ($ACCOUNT_INDEX, $CATEGORY_INDEX) WHERE account_id BETWEEN 500000 AND 509999 AND status=2 AND created_at >= $JAN01 AND created_at < $JAN13 GROUP BY status ORDER BY status" \
  "SELECT status, COUNT(*) AS row_count, SUM(amount) AS total_amount FROM bench_records FORCE INDEX ($ACCOUNT_INDEX) WHERE account_id BETWEEN 500000 AND 509999 AND status=2 AND created_at >= $JAN01 AND created_at < $JAN13 GROUP BY status ORDER BY status"

echo 'ALL_Q3_Q10_COMPLETED'
