# Tuần 3 — Tối ưu truy vấn, bảo mật, monitoring và tự động hóa

## Phạm vi

Tiếp nối workload `query_perf.bench_records` và truy vấn baseline của tuần 2. Tuần này chuẩn bị phép đo trước/sau index, rà soát bảo mật transport và slow-query logging, provision CloudWatch dashboard bằng CloudFormation, rồi ghi lại kết quả thật. Không khẳng định cải thiện hiệu năng nếu chưa chạy cùng query trên cùng dữ liệu và lưu output.

## Checklist

| Yêu cầu | Việc làm / kiểm chứng | Trạng thái |
|---|---|---|
| Tối ưu truy vấn và so sánh trước/sau | Chạy cùng workload 5 lần trước và sau, kiểm tra index và so sánh kết quả | Đã đo thật trên 1.000.000 dòng; median EXPLAIN ANALYZE 357 ms → 16.2 ms, covering index range scan sau tối ưu. Transcript ở `evidence/query-benchmark.txt` |
| Bảo mật kết nối và log | `rds/security-checks.sql` kiểm tra TLS và slow-query settings; kết nối chỉ từ EC2 trong client SG | TLS certificate verification thành công; RDS bắt buộc TLS (`require_secure_transport=ON`); slow log bật, threshold 1s. Credential được reset theo user approval và giữ ngoài Git |
| Monitoring | CloudWatch dashboard gồm CPU/connection, read/write latency, và slow-query events | Stack/dashboard đã xác minh; sau probe TLS bổ sung, CloudWatch filter và dashboard widget cùng hiển thị event `2026-12-25T02:34:42.614911Z`, `Query_time=1.200288s`. AWS log-stream `lastEventTimestamp` còn stale, nên bằng chứng dùng log event thực và widget đã refresh |
| Automation/IaC | CloudFormation quản lý dashboard với parameter DB/log group và tags Project/Owner | Đã validate template và stack `CREATE_COMPLETE` |

## Trình tự SQL khi tài nguyên sẵn sàng

1. RDS/EC2 đã khởi động; client EC2 dùng RDS CA bundle chính thức và TLS certificate verification.
2. Baseline query đã chạy năm lần trước khi index; `SHOW INDEX` chỉ có PRIMARY.
3. Tạo `idx_bench_account_created_status_amount` một lần; xác nhận đủ bốn cột trong index.
4. Chạy cùng query năm lần sau index; so sánh cả kết quả nhóm status lẫn plan. Các số liệu thật nằm trong `evidence/query-benchmark.txt`.
5. Bật `require_secure_transport=ON`, xác minh slow log `ON`, threshold 1 giây; probe `SLEEP(1.2)` làm `Slow_queries` tăng từ 2 lên 3.
6. EC2 và RDS đã dừng sau khi hoàn tất; trạng thái cuối được ghi trong `evidence/deployment-status.txt`.

## Monitoring/IaC đã xác minh

- Stack: `mysql-query-performance-week3-monitoring` — `CREATE_COMPLETE`.
- Dashboard: `mysql-query-performance-week3` ở `us-east-1`.
- Template chỉ tạo CloudWatch dashboard, không tạo hay sửa DB, EC2, IAM, security groups hoặc credentials.
- Dashboard có metric CPU/active connections, read/write latency và truy vấn slow-query log group `/aws/rds/instance/database-1/slowquery`.
- Ảnh dashboard có event probe mới tại [`evidence/03-cloudwatch-dashboard.png`](evidence/03-cloudwatch-dashboard.png); CloudWatch filter output/SSM command ghi trong `evidence/deployment-status.txt`.
- Xem transcript xác minh trong [`evidence/`](evidence/README.md).

## Monitoring option và resource tags

- Enhanced Monitoring đã tắt. RDS dùng Database Insights Standard; tùy chọn Advanced bị khóa trong Learner Lab và trang Modify không có công tắc Performance Insights. Vì vậy Performance Insights không được bật/xác minh trong môi trường này. Xem [ảnh giới hạn monitoring](../week2/evidence/04-rds-monitoring-limit.png).
- Tags `Project=mysql-query-performance-optimization` và `Owner=student-team` đã được xác minh trên EC2 và RDS qua [ảnh tags EC2](../week2/evidence/17-ec2-tags.png) và [ảnh tags RDS](../week2/evidence/17-rds-tags.png).
- CloudFormation template khai báo cùng hai tags cho dashboard, và lệnh deploy trong [hướng dẫn IaC](cloudformation/README.md) truyền hai tags cho stack.

## Trạng thái tài nguyên

- EC2 `i-0dc324b919a49930a` dùng `LabInstanceProfile`, trạng thái `stopped`.
- RDS `database-1` ở private network, storage encrypted, trạng thái `stopped`.

## Worklog và minh chứng

Worklog theo ngày, vai trò, kết quả và số giờ của từng thành viên: [`worklog.md`](worklog.md).

`evidence/` chứa transcript và ảnh xác minh benchmark, bảo mật, CloudWatch và trạng thái tài nguyên.
