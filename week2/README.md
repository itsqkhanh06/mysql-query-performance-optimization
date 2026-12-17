# Tuần 2 — Triển khai lõi và kiểm tra

## Phạm vi

Tuần này tập trung triển khai EC2 benchmark client và RDS for MySQL trong foundation VPC tuần 1; đặt RDS trong private subnet, chỉ nhận TCP 3306 từ security group client, bật slow query log và xuất log sang CloudWatch Logs. Enhanced Monitoring phải tắt; bật Performance Insights nếu Learner Lab cho phép. Chuẩn bị dữ liệu và workload; chỉ ghi baseline khi đã chạy và lưu kết quả thật.

Đây là kế hoạch triển khai của nhóm, diễn giải yêu cầu môn học thành các bước cụ thể; không phải trích nguyên văn yêu cầu của giảng viên. Tối ưu ít nhất 10 truy vấn, bảng so sánh trước/sau và dữ liệu tối thiểu 1.000.000 dòng là mục tiêu toàn đề tài, không được xem là hoàn thành trong tuần 2 nếu chưa đo thực tế.

## Checklist đối chiếu

| Yêu cầu tuần 2 | Việc cần làm | Cách kiểm chứng | Minh chứng cần lưu | Trạng thái hiện tại |
|---|---|---|---|---|
| EC2 benchmark client và RDS trong VPC tuần 1 | Tái sử dụng VPC `10.40.0.0/16`; client trong public subnet, RDS private | EC2/RDS/VPC/subnet IDs, trạng thái và cấu hình trong Console | Ảnh cấu hình EC2, RDS và subnet group | Đã triển khai và kiểm tra trước khi dừng sau khi thu thập bằng chứng: EC2 `i-0dc324b919a49930a` (`t3.micro`, `us-east-1b`) ở trạng thái Stopped; RDS `database-1` (`db.t3.micro`, MySQL 8.4.13, Publicly accessible=No) có trạng thái Stopped trong Console |
| RDS private, slow query log, CloudWatch Logs | Tạo DB subnet group từ private subnet; cấu hình parameter group và export `slowquery` | Publicly accessible=false; subnet group; parameter group; log group và log events | Ảnh RDS connectivity/log exports, parameter, CloudWatch Logs | DB subnet group `mysql-query-performance-db-subnets` có 2 private subnet; DB SG chỉ nhận TCP 3306 từ client SG; parameter group `mysql-query-performance-mysql84` đặt `slow_query_log=1`, `long_query_time=1`, `log_output=FILE`; RDS reboot đã hoàn tất; post-reboot diagnostic xác nhận `slow_query_log=ON`, ngưỡng 1 giây, counter 0→1 sau probe; CloudWatch stream `database-1` đã ghi hai event `SLEEP(1.5)`; ảnh tại `evidence/15-cloudwatch-slowquery-event.png` |
| Enhanced Monitoring tắt; Performance Insights nếu có | Tắt Enhanced Monitoring; thử tùy chọn Performance Insights và ghi rõ nếu lab không cung cấp | Rà cấu hình monitoring trên DB instance sau khi tạo xong | Ảnh monitoring settings | Enhanced Monitoring tắt; Database Insights ở Standard; Advanced bị khóa, không thấy công tắc Performance Insights trong Modify |
| EC2 kết nối RDS | Cho phép inbound 3306 từ đúng client SG; chạy kiểm tra TCP và truy vấn SQL | Kết nối MySQL thành công và truy vấn `SELECT 1` | Ảnh terminal có lệnh/kết quả, không lộ mật khẩu | Transcript ghi nhận import SQL từ EC2 thành công; baseline trả `connection_check=1` và `EXPLAIN ANALYZE` hoàn tất; ảnh terminal chưa lưu |
| Dữ liệu/workload/baseline | Chuẩn bị schema và workload SQL; chạy chỉ khi DB sẵn sàng và lưu tham số/kết quả | Đếm dòng, lệnh workload, output baseline | Kết quả CLI có timestamp và thông số | Schema đã nạp, output xác nhận `row_count=1000000`; baseline đã chạy; transcript cho thấy full scan 1,000,000 rows, `EXPLAIN ANALYZE` khoảng 358 ms và `SLEEP(1.2)` hoàn tất (`0`); chưa đo trước/sau tối ưu. Xem [slow-log diagnostic](rds/diagnose-slow-log.sql) và [output hiện thời trước reboot](evidence/12-slow-log-effective-before-reboot.txt) |

## Trạng thái AWS đã xác minh

- VPC foundation: `vpc-02dc6f2aa563792fe`, `10.40.0.0/16`; EC2 dùng public subnet `subnet-05bdcd43a6a58d9c5`.
- Client SG `sg-0af8a8d8d20b9dac1` giữ inbound trống; DB SG `sg-0c86d17fa796c9405` nhận TCP 3306 từ client SG.
- SG SSH phụ `sg-0f66d8ebab0c2c4bb` đã tạo và gắn EC2; inbound có ba rule TCP 22, mỗi rule giới hạn một IP `/32` do người dùng duyệt. Không ghi IP cá nhân vào repository.
- EC2 `i-0dc324b919a49930a` (Amazon Linux 2023, `t3.micro`, 8 GiB gp3) đã được kiểm tra SSH và kết nối DB, sau đó dừng; Console xác nhận trạng thái Stopped. Khi khởi động lại để tái lập, đọc public IPv4 hiện tại trong EC2 Console vì IP động có thể đổi.
- DB subnet group `mysql-query-performance-db-subnets` dùng hai private subnet. RDS `database-1` (`db.t3.micro`, MySQL Community 8.4.13) đã được kiểm tra Available trước đó, rồi dừng tạm sau khi thu thập minh chứng. Console hiện xác nhận `Stopped temporarily` và 0 connections. Publicly accessible `No`, storage gp2 20 GiB, autoscaling tắt. RDS có thể tự khởi động lại sau tối đa 7 ngày; phí storage/backup tiếp tục.
- EC2 benchmark client và RDS đều có tags `Project=mysql-query-performance-optimization` và `Owner=student-team`; đã xác minh trên trang Tags của từng tài nguyên. Ảnh tại [evidence 17](evidence/README.md).
- Parameter group `mysql-query-performance-mysql84` đã cập nhật và AWS báo hoàn tất. Slow-query export được chọn; RDS đã reboot trước khi kiểm thử, runtime sau reboot xác nhận ON/1s, và hai CloudWatch event đã xác minh tại `evidence/15-cloudwatch-slowquery-event.png`. Sau khi xong kiểm tra, RDS đã dừng tạm; xem trạng thái cuối cùng trong [evidence 16](evidence/README.md). Enhanced Monitoring tắt. Database Insights Standard đang hoạt động; Advanced bị khóa và Performance Insights không có công tắc ở trang Modify.
- Kết nối TCP 3306 từ EC2 tới RDS đã được kiểm tra; transcript ghi nhận SQL import thành công và `row_count=1000000`. Ảnh RDS/SG/monitoring/log-export đã lưu trong `evidence/`; baseline đã chạy và có output tại `evidence/09-workload-baseline.txt`; reboot được xác nhận tại `evidence/13-rds-reboot-console.txt`; probe sau reboot đã xác nhận counter 0→1; CloudWatch event đã ghi tại `evidence/15-cloudwatch-slowquery-event.txt`.

Xem [worklog](worklog.md) và [danh mục minh chứng](evidence/README.md). Báo cáo được lưu riêng trên máy để nộp độc lập.
