# Benchmark Q3–Q10 ngày 30/12/2026

## Môi trường và cách chạy

- AWS Learner Lab, account `637423272984`, region `us-east-1`.
- EC2 `i-0dc324b919a49930a`, truy cập bằng AWS Systems Manager Run Command; RDS `database-1`.
- Chạy `week4/rds/benchmark-q3-q10.sh` trên EC2 với MySQL TLS và dữ liệu `query_perf.bench_records` gồm 1.000.000 dòng.
- Mỗi truy vấn được chạy 5 lần bằng `EXPLAIN ANALYZE` trước và sau tối ưu. Script lấy median thời gian iterator gốc, ghi kế hoạch đọc dữ liệu và so sánh output SELECT.
- Kết quả Run Command: `Success`, kết thúc bằng `ALL_Q3_Q10_COMPLETED`.

## Kết quả

| Query | Index sau tối ưu | Median trước (ms) | Median sau (ms) | Giảm thời gian | EXPLAIN trước → sau | Output |
|---|---|---:|---:|---:|---|---|
| Q3 | `idx_bench_account_created_status_amount` | 350 | 0,0809 | 99,98% | Table scan 1.000.000 dòng → covering index range scan, 1 dòng | Khớp |
| Q4 | `idx_bench_account_created_status_amount` | 353 | 16,5 | 95,33% | Table scan 1.000.000 dòng → covering index range scan, 20.000 dòng | Khớp |
| Q5 | `idx_bench_category_created_status_amount` | 278 | 0,51 | 99,82% | Table scan 1.000.000 dòng → covering index range scan, 1.000 dòng | Khớp |
| Q6 | `idx_bench_category_created_status_amount` | 304 | 5,13 | 98,31% | Table scan 1.000.000 dòng → covering index range scan, 10.000 dòng | Khớp |
| Q7 | `idx_bench_category_created_status_amount` | 340 | 0,361 | 99,89% | Table scan 1.000.000 dòng → covering index range scan, 346 dòng | Khớp |
| Q8 | `idx_bench_account_created_status_amount` | 360 | 7,97 | 97,79% | Table scan 1.000.000 dòng → covering index range scan, 10.000 dòng | Khớp |
| Q9 | `idx_bench_category_created_status_amount` | 343 | 0,434 | 99,87% | Table scan 1.000.000 dòng → covering index range scan, 432 dòng | Khớp |
| Q10 | `idx_bench_account_created_status_amount` | 507 | 4,05 | 99,20% | Table scan 1.000.000 dòng → covering index range scan, 10.000 dòng | Khớp |

## Năm mẫu thời gian (ms)

| Query | Trước | Sau |
|---|---|---|
| Q3 | 536, 341, 340, 366, 350 | 1,76, 0,0772, 0,0809, 0,0876, 0,0734 |
| Q4 | 353, 358, 358, 351, 352 | 29,6, 16,3, 16,5, 16,2, 16,8 |
| Q5 | 280, 277, 276, 279, 278 | 0,502, 0,501, 0,510, 0,518, 0,511 |
| Q6 | 318, 302, 303, 306, 304 | 8,34, 5,12, 5,15, 5,13, 5,12 |
| Q7 | 342, 340, 340, 340, 341 | 0,397, 0,362, 0,356, 0,361, 0,360 |
| Q8 | 390, 523, 360, 354, 348 | 12,2, 7,94, 8,00, 7,97, 7,95 |
| Q9 | 343, 345, 344, 339, 340 | 0,438, 0,496, 0,433, 0,434, 0,421 |
| Q10 | 491, 534, 366, 1851, 507 | 7,87, 3,98, 4,05, 3,97, 4,07 |

Q10 có một mẫu baseline 1.851 ms, là giá trị ngoại lệ trong năm mẫu; median dùng để so sánh là 507 ms. Log slow-query ghi nhận mẫu `EXPLAIN ANALYZE` trước tối ưu này với `Rows_examined=1000000`.

## Xác minh CloudWatch ngày 30/12

- Slow-query log `/aws/rds/instance/database-1/slowquery` ghi probe `SELECT SLEEP(2)` với `Query_time=2.001164` giây.
- Cùng log group ghi Q10 `EXPLAIN ANALYZE` table scan với `Query_time=1.851818` giây và `Rows_examined=1000000`.
- Metric `AWS/RDS:CPUUtilization` có dữ liệu theo phút trong lúc kiểm tra; `DatabaseConnections` ghi nhận trung bình 1 kết nối ở phút 09:41 UTC.
- RDS ở trạng thái `available`; `MonitoringInterval=0`, `PerformanceInsightsEnabled=False`.

Các số liệu trên là transcript AWS CLI/SSM thu trực tiếp trong phiên ngày 30/12/2026.
