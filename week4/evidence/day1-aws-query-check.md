# Kiểm tra truy vấn category/date trên AWS

Ngày kiểm tra: 27/12/2026
Lần chạy lại benchmark: `2026-12-27T06:16:49Z` trước index và `2026-12-27T06:19:58Z` sau index.
Account ID: `637423272984`
Region: `us-east-1`
Nguồn kiểm tra: AWS Console, EC2 Instance Connect và Session Manager.

## Trạng thái ban đầu

- RDS `database-1` ở trạng thái `Available` sau khi khởi động.
- EC2 `i-0dc324b919a49930a` ở trạng thái `Running`, instance type `t3.micro`, role `LabRole`.
- Kết nối tới EC2 bằng Session Manager thành công.
- MySQL client kết nối RDS bằng CA bundle và xác minh chứng thư máy chủ.
- Bảng `query_perf.bench_records` có 1.000.000 dòng.
- Trước khi thêm index, bảng có primary key và index `idx_bench_account_created_status_amount` trên `(account_id, created_at, status, amount)`.

Thông tin xác thực được đọc từ file cấu hình cục bộ trên EC2 và không được đưa vào lệnh, transcript hay repository.

## Truy vấn được kiểm tra

```sql
SELECT status, COUNT(*), SUM(amount)
FROM bench_records
WHERE category_id = 120
  AND created_at >= '2024-01-01'
  AND created_at < '2025-01-01'
GROUP BY status;
```

Lệnh kiểm tra kế hoạch:

```bash
mysql --defaults-extra-file=/home/ec2-user/.my.cnf \
  --ssl-ca=/home/ec2-user/global-bundle.pem \
  --ssl-verify-server-cert -D query_perf \
  -e "EXPLAIN ANALYZE SELECT status, COUNT(*), SUM(amount) FROM bench_records WHERE category_id=120 AND created_at >= '2024-01-01' AND created_at < '2025-01-01' GROUP BY status"
```

## Kết quả quan sát

### Baseline không dùng index

- Vì index Q2 đã tồn tại, baseline được chạy với `IGNORE INDEX (idx_bench_category_created_status_amount)` để tránh xóa index khỏi RDS.
- Kế hoạch thực thi đọc toàn bảng `bench_records`, khoảng `1e+6` dòng.
- Có 1.000 dòng thỏa điều kiện.
- `EXPLAIN ANALYZE` báo thời gian khoảng `355 ms` trong lần chạy này.
- Ảnh: [baseline không dùng index](quytchin-q2-before-index-2026-12-27.png).

### Sau khi dùng index

Chạy lại cùng truy vấn không ép bỏ index. `EXPLAIN ANALYZE` cho thấy covering index range scan dùng `idx_bench_category_created_status_amount`, đọc 1.000 dòng, tổng thời gian khoảng `0.90 ms` trong lần chạy lúc `06:19:58Z`. Ảnh: [kết quả sau index](quytchin-q2-after-index-2026-12-27.png).

Đây là một lần đo mới ở mỗi trạng thái, không phải median. So sánh lần chạy này cho thấy khoảng 395 lần nhanh hơn, nhưng cần chạy lặp trong điều kiện ổn định và xác nhận kết quả `SELECT` trước khi chốt số liệu báo cáo.

## Dọn tài nguyên

Sau khi chụp ảnh, AWS CLI gửi yêu cầu dừng RDS `database-1` và EC2 `i-0dc324b919a49930a`. CLI trả trạng thái `stopping` cho cả hai. Chưa ghi nhận xác nhận cuối cùng `stopped` trong lần chạy lại này.

## Ảnh minh chứng AWS Console/CloudShell

![AWS Console and CloudShell showing the latest AWS resource status](aws-status-2026-12-27.png)

Ảnh trạng thái dừng trước đó được giữ riêng. Hai ảnh benchmark ở trên được chụp bằng Chrome DevTools, giữ nguyên đầu ra AWS Console/CloudShell và hiển thị Account ID cùng Region.
