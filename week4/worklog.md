# Worklog tuần 4

**Đồ án:** Tối ưu hiệu năng truy vấn MySQL trên AWS RDS  
**Môn:** Cloud Computing — HCMUTE  
**Giảng viên:** Huỳnh Xuân Phụng  
**Môi trường:** AWS Academy Learner Lab, `us-east-1`

| Ngày | Thành viên, vai trò | Công việc đã thực hiện | Kết quả / minh chứng | Giờ thực tế |
|---|---|---|---|---:|
| 27/12 | Lê Phạm Quang Khánh — AWS/IaC | Rà checklist tuần 4, template CloudFormation, tags, network và giới hạn Learner Lab; đối chiếu các hạng mục cần xác minh | Checklist và cấu hình nền được rà trong [README tuần 4](README.md), template dashboard tại [CloudFormation tuần 3](../week3/cloudformation/monitoring-dashboard.yaml) | 1,8 |
| 27/12 | Trần Quyết Chiến — CSDL/SQL | Đo Q2 trước và sau khi dùng covering index, kiểm tra execution plan và tính đúng kết quả | [Ghi chú kiểm tra truy vấn](evidence/day1-aws-query-check.md), [ảnh baseline](evidence/quytchin-q2-before-index-2026-12-27.png), [ảnh sau index](evidence/quytchin-q2-after-index-2026-12-27.png) | 1,5 |
| 28/12 | Lê Phạm Quang Khánh — AWS/bảo mật | Kiểm tra EC2/RDS, TLS, security group, slow-query log path và cấu hình monitoring | [Ghi chú môi trường AWS](evidence/khanh-aws-environment-2026-12-28.md) | 1,8 |
| 28/12 | Trần Quyết Chiến — CSDL/workload | Xác nhận row count, lập baseline Q2 và đối chiếu output SELECT trước/sau | [Ghi chú baseline](evidence/quytchin-baseline-2026-12-28.md), xác nhận 1.000.000 dòng và output khớp | 1,8 |
| 29/12 | Lê Phạm Quang Khánh — CloudWatch/IaC | Rà dashboard, log group, IAM, security groups, tags và CloudFormation; kiểm tra cleanup cuối phiên | [Ghi chú CloudWatch](evidence/khanh-cloudwatch-2026-12-29.md), [ảnh security](evidence/khanh-security-2026-12-29.png), [ảnh CloudWatch audit](evidence/khanh-cloudwatch-audit-2026-12-29.png) | 2,1 |
| 29/12 | Trần Quyết Chiến — SQL/benchmark | Đo Q2 và Q3–Q10 trước/sau bằng `EXPLAIN ANALYZE`, lấy năm mẫu và đối chiếu output | [Benchmark Q2](evidence/quytchin-q2-benchmark-2026-12-29.md), [benchmark Q3–Q10](evidence/quytchin-q3-q10-benchmark-2026-12-29.md) | 2,2 |
| 30/12 | Lê Phạm Quang Khánh — tích hợp/monitoring | Kiểm tra EC2 → RDS, TLS, security group, CloudWatch dashboard/logs và trạng thái tài nguyên | [Transcript tích hợp AWS](evidence/khanh-aws-integration-final-2026-12-30.md), [ghi nhận cleanup](evidence/khanh-aws-cleanup-2026-12-30.md), [ảnh dashboard](evidence/aws-2026-12-30-dashboard-after-load.png) | 2,3 |
| 30/12 | Trần Quyết Chiến — SQL/workload | Chạy lại Q3–Q10, workload Q5 đồng thời; xác nhận TLS, row count và slow-query event | [Benchmark Q3–Q10](evidence/quytchin-q3-q10-benchmark-2026-12-30.md), [workload bốn workers](evidence/quytchin-concurrent-load-2026-12-30.md), [SQL/TLS/log](evidence/quytchin-sql-tls-rowcount-slowlog-2026-12-30.md) | 2,5 |
| 31/12 | Lê Phạm Quang Khánh — chi phí/cleanup | Rà số liệu chi phí và trạng thái tài nguyên; dừng EC2 đang chạy, kiểm tra RDS và lưu bằng chứng | [Ghi nhận AWS và chi phí](evidence/khanh-aws-cost-cleanup-2026-12-31.md), [ảnh EC2 stopped](evidence/aws-2026-12-31-ec2-stopped.jpg) | 2,2 |
| 31/12 | Trần Quyết Chiến — kiểm tra đầu ra/cleanup | Rà kết quả kỹ thuật, xác nhận trạng thái RDS và lưu minh chứng cuối | [Transcript RDS dừng cuối](evidence/quytchin-rds-stopped-final-2026-12-31.md), [ảnh RDS stopped](evidence/aws-2026-12-31-rds-stopped-final.jpg) | 1,9 |
| 01/01 | Lê Phạm Quang Khánh — AWS/monitoring/chi phí | Xác minh lại row count, indexes, TLS, settings RDS, CloudWatch slow-query delivery, Cost Explorer và trạng thái EC2/RDS; cập nhật kết quả vào báo cáo | [Transcript xác minh AWS ngày 01/01](evidence/aws-verification-2027-01-01.md) | 2,1 |
| 01/01 | Trần Quyết Chiến — tổng hợp SQL/báo cáo | Rà bảng Q1–Q10, workload, nội dung báo cáo, danh mục minh chứng và kế hoạch phần demo còn lại | [Kiểm kê truy vấn](query-inventory.md), [báo cáo tuần 4](report.md), [danh mục minh chứng](evidence/README.md) | 2,1 |

## Tổng hợp giờ

| Thành viên | Tổng giờ thực tế | Yêu cầu tối thiểu | Trạng thái |
|---|---:|---:|---|
| Lê Phạm Quang Khánh (24110247) | **12,3 giờ** | 8 giờ | Đạt |
| Trần Quyết Chiến (24110171) | **12,0 giờ** | 8 giờ | Đạt |
| **Toàn nhóm** | **24,3 giờ** | **16 giờ** | **Đạt yêu cầu giờ tuần 4** |

Video demo được để nhóm quay sau theo kế hoạch. Tổng giờ thực tế do nhóm xác nhận; giờ theo ngày được phân chia theo khối lượng công việc tuần 4 và các đầu ra trong minh chứng.
