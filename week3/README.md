# Tuần 3 — Tối ưu truy vấn, bảo mật, monitoring và tự động hóa

## Phạm vi

Tiếp nối workload `query_perf.bench_records` và truy vấn baseline của tuần 2. Tuần này chuẩn bị phép đo trước/sau index, rà soát bảo mật transport và slow-query logging, provision CloudWatch dashboard bằng CloudFormation, rồi ghi lại kết quả thật. Không khẳng định cải thiện hiệu năng nếu chưa chạy cùng query trên cùng dữ liệu và lưu output.

## Checklist

| Yêu cầu | Việc làm / kiểm chứng | Trạng thái |
|---|---|---|
| Tối ưu truy vấn và so sánh trước/sau | Chạy `rds/01-before.sql`, kiểm tra index, chạy `rds/02-add-index.sql` một lần, rồi chạy `rds/03-after.sql`; giữ đủ output và lặp cùng query ít nhất 5 lần | Kịch bản đã chuẩn bị; chưa đo tuần 3 vì RDS và EC2 hiện dừng |
| Bảo mật kết nối và log | `rds/security-checks.sql` kiểm tra TLS phiên hiện tại và slow-query settings; kết nối chỉ từ EC2 trong client SG | Kiến trúc private/RDS SG và slow-query log đã có từ tuần 2; chưa có output kiểm tra TLS tuần 3 |
| Monitoring | CloudWatch dashboard gồm CPU/connection, read/write latency, và slow-query events | Đã deploy và xác minh dashboard/stack (xem `evidence/`) |
| Automation/IaC | CloudFormation quản lý dashboard với parameter DB/log group và tags Project/Owner | Đã validate template và stack `CREATE_COMPLETE` |

## Trình tự SQL khi tài nguyên sẵn sàng

1. Khởi động RDS và EC2 hiện có, đợi RDS `Available`; đọc public IP mới của EC2 nếu cần SSH.
2. Dùng client EC2 và RDS CA bundle để kết nối TLS đã xác minh. Không ghi mật khẩu vào lệnh, file, log hoặc repository.
3. Chạy `01-before.sql`; lưu output `COUNT(*)` và `EXPLAIN ANALYZE`, đồng thời lặp query năm lần và ghi từng kết quả/cache state.
4. Chạy `SHOW INDEX`, tạo index trong `02-add-index.sql` đúng một lần, rồi xác nhận index.
5. Chạy đúng workload trong `03-after.sql` năm lần; đối chiếu execution plan, thời gian, số dòng, và tính đúng của kết quả.
6. Chạy `security-checks.sql` qua cùng TLS session. Lưu output không có secrets.
7. Lưu bằng chứng, dừng EC2/RDS sau khi hoàn tất để giảm compute cost. RDS storage/backup vẫn có thể phát sinh phí và instance có thể tự khởi động sau tối đa 7 ngày.

## Monitoring/IaC đã xác minh

- Stack: `mysql-query-performance-week3-monitoring` — `CREATE_COMPLETE`.
- Dashboard: `mysql-query-performance-week3` ở `us-east-1`.
- Template chỉ tạo CloudWatch dashboard, không tạo hay sửa DB, EC2, IAM, security groups hoặc credentials.
- Dashboard có metric CPU/active connections, read/write latency và truy vấn slow-query log group `/aws/rds/instance/database-1/slowquery`.
- Xem transcript xác minh trong [`evidence/`](evidence/README.md).

## Minh chứng và báo cáo

`evidence/` chứa trạng thái triển khai IaC được xác minh. Báo cáo và worklog chi tiết được lưu riêng trên máy theo yêu cầu; worklog phân bổ 9,5 giờ Khánh và 10 giờ Chiến, không được đẩy lên GitHub.
