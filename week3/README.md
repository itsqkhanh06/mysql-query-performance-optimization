# Tuần 3 — Tối ưu truy vấn, bảo mật, monitoring và tự động hóa

## Phạm vi

Tiếp nối workload `query_perf.bench_records` và truy vấn baseline của tuần 2. Tuần này chuẩn bị phép đo trước/sau index, rà soát bảo mật transport và slow-query logging, provision CloudWatch dashboard bằng CloudFormation, rồi ghi lại kết quả thật. Không khẳng định cải thiện hiệu năng nếu chưa chạy cùng query trên cùng dữ liệu và lưu output.

## Checklist

| Yêu cầu | Việc làm / kiểm chứng | Trạng thái |
|---|---|---|
| Tối ưu truy vấn và so sánh trước/sau | Chạy cùng workload 5 lần trước và sau, kiểm tra index và so sánh kết quả | Đã đo thật trên 1.000.000 dòng; median EXPLAIN ANALYZE 357 ms → 16.2 ms, covering index range scan sau tối ưu. Transcript ở `evidence/query-benchmark.txt` |
| Bảo mật kết nối và log | `rds/security-checks.sql` kiểm tra TLS và slow-query settings; kết nối chỉ từ EC2 trong client SG | TLS certificate verification thành công; RDS bắt buộc TLS (`require_secure_transport=ON`); slow log bật, threshold 1s. Credential được reset theo user approval và giữ ngoài Git |
| Monitoring | CloudWatch dashboard gồm CPU/connection, read/write latency, và slow-query events | Dashboard/stack đã xác minh; widget hiển thị event probe cũ. Probe tuần 3 tăng `Slow_queries` 2→3; chưa quan sát được event probe mới trong CloudWatch lúc kiểm tra |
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
- Xem transcript xác minh trong [`evidence/`](evidence/README.md).

## Trạng thái tài nguyên cuối lần kiểm tra

Ngày 25/12/2026, benchmark hoàn tất qua EC2 `i-0dc324b919a49930a` với profile `LabInstanceProfile`; CLI xác nhận EC2 và RDS đều `stopped`. RDS master password được đặt lại sau khi user cho phép; giá trị random chỉ nằm trong `/home/ec2-user/.my.cnf` trên EBS mã hóa, quyền `600`, không nằm trong repository. Xem trạng thái cuối trong `evidence/deployment-status.txt`.

## Minh chứng và báo cáo

`evidence/` chứa trạng thái triển khai IaC được xác minh. Báo cáo và worklog chi tiết được lưu riêng trên máy theo yêu cầu; worklog phân bổ 9,5 giờ Khánh và 10 giờ Chiến, không được đẩy lên GitHub.
