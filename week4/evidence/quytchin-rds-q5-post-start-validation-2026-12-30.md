# Kiểm tra truy vấn Q5 sau khi mở Learner Lab — 30/12/2026

## Thông tin lần chạy

- Tài khoản Learner Lab: `637423272984`
- Region: `us-east-1`
- EC2: `i-0dc324b919a49930a`
- RDS: `database-1`
- Phương thức: Systems Manager Run Command, trạng thái `Success`, response code `0`
- Command ID: `ebed280b-edbd-4d24-b7c3-2932c65ac6b6`
- Thời gian SSM ghi nhận: `2026-12-30 10:26:36–10:27:06 UTC`

## Truy vấn xác minh

```sql
SELECT COUNT(*), SUM(amount)
FROM bench_records FORCE INDEX (idx_bench_category_created_status_amount)
WHERE category_id = 120
  AND created_at >= '2024-01-01'
  AND created_at < '2024-01-13';
```

Đầu ra truy vấn: `1000`, `496200.00`. Kết quả khớp với Q5 đã lưu trong transcript workload ngày 30/12.

## Giới hạn của lần chạy

Đầu ra SSM cũng có bốn dòng worker với số lượt bằng `0`. Vì vậy, lần chạy này chỉ xác minh một truy vấn đọc dữ liệu sau khi mở lab; không được tính là workload đồng thời hay benchmark. Workload hợp lệ 4 worker × 5 lượt được ghi riêng tại [quytchin-concurrent-load-2026-12-30.md](quytchin-concurrent-load-2026-12-30.md).
