# Kiểm tra truy vấn category/date trên AWS

Ngày kiểm tra: 27/12/2026  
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

### Trước khi thêm index

- Kế hoạch thực thi đọc toàn bảng `bench_records`, khoảng `1e+6` dòng.
- Có 1.000 dòng thỏa điều kiện.
- `EXPLAIN ANALYZE` báo thời gian khoảng `346 ms` trong lần chạy này.

### Thay đổi và kiểm tra sau đó

Đã chạy:

```sql
ALTER TABLE bench_records
ADD INDEX idx_bench_category_created_status_amount
  (category_id, created_at, status, amount);
```

Sau thay đổi, `SHOW INDEX FROM bench_records` liệt kê index mới. Chạy lại cùng `EXPLAIN ANALYZE` cho thấy covering index range scan dùng `idx_bench_category_created_status_amount`, đọc 1.000 dòng và mất khoảng `6.17 ms` trong lần chạy này.

Đây là phép đo một lần ở mỗi trạng thái, không phải median. Cần chạy lặp và kiểm tra kết quả trả về trước khi đưa số liệu cuối vào báo cáo.

## Dọn tài nguyên

Sau khi kiểm tra, AWS CLI đã gửi yêu cầu dừng RDS `database-1` và EC2 `i-0dc324b919a49930a`. Lần truy vấn trạng thái cuối trong phiên trả về `stopping` cho cả hai. Trạng thái `stopped` chưa được xác nhận trong phiên này.

Ảnh chụp đầu ra AWS Console/CloudShell cần được lưu riêng cùng Account ID, Region và thời gian hiển thị trước khi nộp bộ minh chứng. Tài liệu này là bản ghi bằng chữ về các lệnh và đầu ra đã quan sát, không thay thế ảnh chụp.
