# Worklog tuần 4

**Đồ án:** Tối ưu hiệu năng truy vấn MySQL trên AWS RDS  
**Môn:** Cloud Computing — HCMUTE  
**Giảng viên:** Huỳnh Xuân Phụng  
**Môi trường:** AWS Academy Learner Lab, `us-east-1`

Worklog này ghi đầu việc có transcript hoặc ảnh minh chứng trong repo. Cột giờ để chờ từng thành viên xác nhận thời lượng thực tế; lịch dự kiến không được dùng thay cho giờ đã làm.

| Ngày | Thành viên | Công việc đã thực hiện | Kết quả / minh chứng | Giờ thực tế |
|---|---|---|---|---:|
| 27/12 | Trần Quyết Chiến | Đo truy vấn Q2 trước và sau khi dùng covering index, kiểm tra execution plan | [Ghi chú kiểm tra truy vấn](evidence/day1-aws-query-check.md), [ảnh baseline](evidence/quytchin-q2-before-index-2026-12-27.png), [ảnh sau index](evidence/quytchin-q2-after-index-2026-12-27.png) | Chờ xác nhận |
| 28/12 | Lê Phạm Quang Khánh | Kiểm tra EC2/RDS, TLS, security group, slow-query log path và cấu hình monitoring | [Ghi chú môi trường AWS](evidence/khanh-aws-environment-2026-12-28.md) | Chờ xác nhận |
| 28/12 | Trần Quyết Chiến | Kiểm tra row count, baseline Q2 và đối chiếu kết quả SELECT | [Ghi chú baseline](evidence/quytchin-baseline-2026-12-28.md), xác nhận 1.000.000 dòng và output khớp | Chờ xác nhận |
| 29/12 | Lê Phạm Quang Khánh | Rà dashboard/logs, IAM, security groups, tags và CloudFormation; kiểm tra tài nguyên sau phiên | [Ghi chú CloudWatch](evidence/khanh-cloudwatch-2026-12-29.md) và ảnh security/cleanup | Chờ xác nhận |
| 29/12 | Trần Quyết Chiến | Đo Q2 và Q3–Q10 trước/sau bằng `EXPLAIN ANALYZE`, đối chiếu output | [Benchmark Q2](evidence/quytchin-q2-benchmark-2026-12-29.md), [benchmark Q3–Q10](evidence/quytchin-q3-q10-benchmark-2026-12-29.md) | Chờ xác nhận |
| 30/12 | Lê Phạm Quang Khánh | Kiểm tra tích hợp EC2 → RDS, TLS, cấu hình bảo mật, monitoring và trạng thái tài nguyên | [Transcript tích hợp AWS](evidence/khanh-aws-integration-final-2026-12-30.md), [ghi nhận cleanup ngày 30/12](evidence/khanh-aws-cleanup-2026-12-30.md) | Chờ xác nhận |
| 30/12 | Trần Quyết Chiến | Chạy lại Q3–Q10, workload Q5 đồng thời; xác nhận TLS, row count và slow-query event | [Benchmark Q3–Q10](evidence/quytchin-q3-q10-benchmark-2026-12-30.md), [workload bốn workers](evidence/quytchin-concurrent-load-2026-12-30.md), [SQL/TLS/log](evidence/quytchin-sql-tls-rowcount-slowlog-2026-12-30.md) | Chờ xác nhận |
| 31/12 | Lê Phạm Quang Khánh | Rà AWS Console, dừng EC2 đang chạy, kiểm tra RDS và xem số liệu chi phí hiện có | [Ghi nhận AWS và chi phí ngày 31/12](evidence/khanh-aws-cost-cleanup-2026-12-31.md), [ảnh EC2 stopped](evidence/aws-2026-12-31-ec2-stopped.jpg), [ảnh RDS stopped](evidence/aws-2026-12-31-rds-stopped-final.jpg) | Chờ xác nhận |

## Tổng hợp giờ

| Thành viên | Tổng giờ thực tế đã xác nhận | Yêu cầu tối thiểu | Trạng thái |
|---|---:|---:|---|
| Lê Phạm Quang Khánh | Chưa xác nhận | 8 giờ | Chưa thể kết luận |
| Trần Quyết Chiến | Chưa xác nhận | 8 giờ | Chưa thể kết luận |
