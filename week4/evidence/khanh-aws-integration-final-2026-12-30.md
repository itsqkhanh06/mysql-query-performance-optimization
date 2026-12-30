# Xác minh AWS tích hợp và trạng thái cuối — 30/12/2026

**Người thực hiện:** Lê Phạm Quang Khánh  
**Tài khoản AWS Academy:** 637423272984  
**Region:** `us-east-1`

## Cách vào và kiểm tra

Mở Learner Lab theo luồng quen thuộc: chọn `Start Lab`, chờ lab sẵn sàng rồi chọn `AWS` để vào Console. EC2 `i-0dc324b919a49930a` dùng `LabInstanceProfile`/`LabRole`; khi CloudShell không giữ được phiên, kiểm tra CLI qua Session Manager trên EC2.

## Kết quả tích hợp và cấu hình

- EC2 tới RDS MySQL qua TCP/3306 hoạt động; TLS được xác minh với cipher `TLS_AES_256_GCM_SHA384`.
- RDS có 1.000.000 dòng trong `query_perf.bench_records`.
- Enhanced Monitoring tắt (`MonitoringInterval=0`); Performance Insights tắt.
- RDS inbound chỉ cho phép port 3306 từ EC2 client security group `sg-0af8a8d8d20b9dac1`; không mở inbound theo IPv4 CIDR.
- Slow-query log group `/aws/rds/instance/database-1/slowquery` và dashboard `mysql-query-performance-week3` tồn tại. Dashboard có widget metric RDS và recent slow-query log events.
- EC2 được dừng sau khi hoàn thành kiểm tra.

## Trạng thái RDS trong AWS Console

Lần kiểm tra cuối trên trang chi tiết `database-1` hiển thị:

```text
Status: Stopped temporarily
Current activity: 0 Connections
Automatic restart: January 06, 2027, 18:24 (UTC+07:00)
Region: us-east-1
Account ID: 637423272984
```

AWS Learner Lab giữ RDS ở trạng thái dừng tạm thời tối đa bảy ngày trước khi tự khởi động lại. Đây là trạng thái Console được quan sát sau kiểm tra, không phải trạng thái suy ra từ lệnh gửi yêu cầu dừng.
