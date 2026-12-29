# Benchmark Q2 ngày 29/12/2026

## Môi trường

- AWS account: `637423272984`
- Region: `us-east-1`
- RDS: `database-1`, MySQL
- Bảng: `query_perf.bench_records`, 1.000.000 dòng
- Thực thi từ EC2 `i-0dc324b919a49930a` qua Systems Manager Run Command; CloudShell dùng AWS CLI.

## Phép đo

Truy vấn lọc `category_id=120`, lấy khoảng thời gian từ `2024-01-01` đến trước `2025-01-01`, rồi nhóm theo `status` và tính `SUM(amount)`. Mỗi phía chạy 5 lần `EXPLAIN ANALYZE`. Baseline dùng `IGNORE INDEX (idx_bench_category_created_status_amount)`; lượt tối ưu dùng `FORCE INDEX` trên cùng index. Thời gian dưới đây là thời gian toàn truy vấn ở dòng gốc của execution plan.

| Lượt | Trước, table scan (ms) | Sau, covering index range scan (ms) |
|---:|---:|---:|
| 1 | 829 | 2,57 |
| 2 | 403 | 0,875 |
| 3 | 371 | 0,915 |
| 4 | 355 | 0,915 |
| 5 | 344 | 1,17 |
| **Median** | **371** | **0,915** |

Kế hoạch trước đọc 1.000.000 dòng từ `bench_records`. Kế hoạch sau dùng covering index range scan, đọc 1.000 dòng. Median giảm khoảng **99,75%**, tương ứng **405,5 lần** nhanh hơn. Hai SELECT chạy với và không dùng index đều trả `status=0`, `SUM(amount)=496200.00`.

## Transcript rút gọn

```text
aws ssm send-command --instance-ids i-0dc324b919a49930a --document-name AWS-RunShellScript ...
CommandId: 718cb4af-a8a6-4fed-a261-ae92357542a8

Q2_before: 829, 403, 371, 355, 344 ms; median=371 ms
Q2_after:  2.57, 0.875, 0.915, 0.915, 1.17 ms; median=0.915 ms
Q2_INDEX_RESULT: 0  496200.00
Q2_BASELINE_RESULT: 0  496200.00
SLOW_QUERY_PROBE: SELECT SLEEP(2), returned 0
SSM invocation status: Success
```

Ảnh CloudShell: [kết quả benchmark và đối chiếu output](quytchin-q2-benchmark-2026-12-29.png).

## Giới hạn

Đây là phép đo trên Learner Lab/RDS `db.t3.micro`, không phải benchmark tải đồng thời. Chưa có số liệu throughput hoặc concurrency bằng sysbench. Tổng truy vấn có benchmark trước/sau vẫn là 2/10; Q3–Q10 chưa chạy.
