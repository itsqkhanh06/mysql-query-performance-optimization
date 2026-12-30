# Workload đồng thời ngày 30/12/2026

## Cách chạy

- Learner Lab `us-east-1`, EC2 `i-0dc324b919a49930a`, RDS `database-1`.
- AWS Systems Manager Run Command `b602892e-b877-4c6b-b401-036839abeefe` hoàn tất `Success`.
- Chạy đồng thời 4 worker, mỗi worker thực hiện 5 lần truy vấn Q5 đã tối ưu, tổng cộng 20 lượt.
- Truy vấn dùng covering index `idx_bench_category_created_status_amount`, lọc `category_id=120` và khoảng ngày 01/01/2024 đến trước 13/01/2024.

## Kết quả

Tất cả 20 lượt trả cùng kết quả `COUNT(*)=1000`, `SUM(amount)=496200.00`.

| Worker | Thời gian 5 lượt (ms) |
|---|---|
| 1 | 247, 63, 65, 69, 55 |
| 2 | 246, 65, 63, 53, 68 |
| 3 | 247, 63, 81, 79, 38 |
| 4 | 247, 61, 55, 64, 49 |

Run Command output kết thúc bằng `CONCURRENT_WORKLOAD_COMPLETED`. Đây là workload đồng thời ngắn với bốn kết nối; chưa phải phép đo tải kéo dài hay benchmark throughput bằng sysbench.

## Phạm vi kết quả

Kịch bản bốn worker là workload đồng thời tương đương để kiểm tra truy vấn trong phạm vi Learner Lab; cả 20 lượt trả cùng dữ liệu và có thời gian thực thi. Phần workload scenario này đã chạy. Kết quả không đại diện cho tải kéo dài và không được mô tả là benchmark throughput của sysbench.
