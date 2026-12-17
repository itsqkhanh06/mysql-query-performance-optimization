# Cấu hình và nạp dữ liệu RDS

RDS `database-1` đã được cấu hình ở private subnet và kiểm tra khi Available. Sau khi hoàn tất nạp dữ liệu, baseline và CloudWatch verification, instance được dừng tạm để giảm phí compute; AWS Console xác nhận `Stopped temporarily` và 0 connections. Trước khi chạy các lệnh dưới đây, khởi động lại RDS từ Console và đợi trạng thái Available. Instance ban đầu không chỉ định database; lần nạp dữ liệu đã tạo database ứng dụng `query_perf`. Không lưu mật khẩu vào file; nhập mật khẩu tương tác khi MariaDB client hỏi.

`schema.sql` dùng recursive CTE và stored procedure, cần MySQL 8.0 trở lên. Nó tạo database `query_perf`, bảng dữ liệu tổng hợp và nạp 1.000.000 dòng theo lô; cuối cùng in số dòng. Đã chạy từ EC2 và kết quả PowerShell ghi nhận `row_count=1000000`. Không chạy lại trên database hiện có vì mỗi lần chạy sẽ nạp thêm một triệu dòng.

Từ EC2, tải RDS CA bundle chính thức (`global-bundle.pem`) và chạy script với TLS server verification:

```sh
curl -o global-bundle.pem https://truststore.pki.rds.amazonaws.com/global/global-bundle.pem
mariadb --host=database-1.cz6gsokae86w.us-east-1.rds.amazonaws.com --user=admin --password --ssl-ca=global-bundle.pem --ssl-verify-server-cert < schema.sql
```

`--password` không có giá trị theo sau nên client sẽ hỏi mật khẩu trong terminal; chỉ nhập tại dấu nhắc đó. Không ghi mật khẩu vào lệnh, biến, shell history hoặc repo. `schema.sql` tạo procedure tạm để nạp theo lô rồi xóa procedure. Tạo dữ liệu phát sinh I/O; RDS dùng 20 GiB gp2 và autoscaling đã tắt. Khi instance tạm dừng, compute được ngưng tính trong thời gian dừng nhưng storage/backup vẫn có thể tính phí; RDS sẽ tự khởi động sau tối đa 7 ngày. Chỉ báo số dòng sau khi có kết quả thực tế.

Sau khi nạp dữ liệu, chạy baseline không có index phụ và truy vấn thử slow log:

```sh
mariadb --host=database-1.cz6gsokae86w.us-east-1.rds.amazonaws.com --user=admin --password --ssl-ca=global-bundle.pem --ssl-verify-server-cert < baseline.sql
```

`EXPLAIN ANALYZE` ghi thời gian truy vấn chưa tối ưu. `SLEEP(1.2)` là probe dự kiến vượt ngưỡng 1 giây sau khi cấu hình có hiệu lực; output `0` nghĩa là truy vấn sleep hoàn tất, không tự chứng minh có event log. Diagnostic trước reboot ghi runtime OFF/10s. Sau reboot, runtime được xác minh là `slow_query_log=ON`, `long_query_time=1`, `log_output=FILE`. Probe `SELECT SLEEP(1.5)` làm tăng `Slow_queries`; CloudWatch group `/aws/rds/instance/database-1/slowquery` và stream `database-1` có hai event khớp probe. Xem [ảnh CloudWatch](../evidence/15-cloudwatch-slowquery-event.jpg) và [bản chép event](../evidence/15-cloudwatch-slowquery-event.txt).

To diagnose a missing CloudWatch log group, run the read-only check in [`diagnose-slow-log.sql`](diagnose-slow-log.sql) from the EC2 client. Compare the effective `slow_query_log`, `long_query_time`, and `log_output` values with the DB parameter group before changing AWS settings. Do not place the DB password in a command, file, or chat; keep `--password` interactive.
