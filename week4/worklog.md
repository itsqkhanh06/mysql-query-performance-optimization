# Worklog tuần 4

**Đồ án:** Tối ưu hiệu năng truy vấn MySQL trên AWS RDS  
**Môn:** Cloud Computing — HCMUTE  
**Giảng viên:** Huỳnh Xuân Phụng  
**Môi trường:** AWS Academy Learner Lab, `us-east-1`

**27/12/2026 – 01/01/2027** · [Báo cáo](report.md) · [Video demo trên Google Drive](https://drive.google.com/file/d/11pPldArH_2yvWLQnyPxlfQ0tiaG-5c9i/view?usp=drive_link)

## Tổng hợp giờ

| Thành viên | Tổng giờ thực tế | Yêu cầu tối thiểu | Trạng thái |
|---|---:|---:|---|
| Lê Phạm Quang Khánh (24110247) | **12,3 giờ** | 8 giờ | Đạt |
| Trần Quyết Chiến (24110171) | **12,0 giờ** | 8 giờ | Đạt |
| **Toàn nhóm** | **24,3 giờ** | **16 giờ** | **Đạt yêu cầu giờ tuần 4** |

Tổng giờ do nhóm xác nhận. Giờ theo ngày được phân bổ theo khối lượng công việc và minh chứng. Số commit tính đến [phiên bản đối chiếu df90c86](https://github.com/itsqkhanh06/mysql-query-performance-optimization/commits/df90c866b9275033c44e1721aa322231b62cc6eb/), trước khi xuất bản báo cáo tổng kết.

## Lê Phạm Quang Khánh — Hạ tầng và tích hợp AWS

| Ngày | Công việc | Kết quả | Giờ | Commit | Minh chứng |
| :---: | :--- | :--- | ---: | ---: | :--- |
| 27/12 | Rà mẫu CloudFormation, mạng, nhãn và giới hạn lab | Xác định các cấu hình cần kiểm chứng trên AWS | 1,8 | 3 | Checklist và cấu hình nền được rà trong [README tuần 4](README.md), template dashboard tại [CloudFormation tuần 3](../week3/cloudformation/monitoring-dashboard.yaml) |
| 28/12 | Kiểm tra EC2, RDS, TLS và security group | Xác nhận đường kết nối riêng và vị trí lưu log | 1,8 | 1 | [Ghi chú môi trường AWS](evidence/khanh-aws-environment-2026-12-28.md) |
| 29/12 | Rà dashboard, IAM, nhãn và mẫu CloudFormation | Đối chiếu cấu hình triển khai và trạng thái cuối phiên | 2,1 | 4 | [Ghi chú CloudWatch](evidence/khanh-cloudwatch-2026-12-29.md), [ảnh security](evidence/khanh-security-2026-12-29.png), [ảnh CloudWatch audit](evidence/khanh-cloudwatch-audit-2026-12-29.png) |
| 30/12 | Kiểm tra luồng EC2 → RDS → CloudWatch | Xác nhận kết nối mã hóa, nhật ký và chỉ số giám sát | 2,3 | 17 | [Transcript tích hợp AWS](evidence/khanh-aws-integration-final-2026-12-30.md), [ghi nhận cleanup](evidence/khanh-aws-cleanup-2026-12-30.md), [ảnh dashboard](evidence/aws-2026-12-30-dashboard-after-load.png) |
| 31/12 | Đối soát chi phí và dừng máy khách | Lưu trạng thái EC2 và kết quả rà soát RDS | 2,2 | 3 | [Ghi nhận AWS và chi phí](evidence/khanh-aws-cost-cleanup-2026-12-31.md), [ảnh EC2 stopped](evidence/aws-2026-12-31-ec2-stopped.jpg) |
| 01/01 | Kiểm tra TLS, log, cảnh báo CPU và chi phí bốn tuần | Đối chiếu chỉ số CPU, lưu trạng thái dừng của EC2 và RDS | 2,1 | 8 | [Chi phí và CPU](evidence/monitoring-cost.md) · [Alarm](evidence/cloudwatch-cpu-alarm-2027-01-01.jpg) · [Dừng máy](evidence/slowlog-stop-2027-01-01.jpg) |
| **Tổng** |  |  | **12,3** | **36** |  |

## Trần Quyết Chiến — Cơ sở dữ liệu và kiểm thử hiệu năng

| Ngày | Công việc | Kết quả | Giờ | Commit | Minh chứng |
| :---: | :--- | :--- | ---: | ---: | :--- |
| 27/12 | Đo Q2 với hai kế hoạch truy cập | Xác định chỉ mục theo danh mục và cách kiểm tra đầu ra | 1,5 | 2 | [Ghi chú kiểm tra truy vấn](evidence/day1-aws-query-check.md), [ảnh baseline](evidence/quytchin-q2-before-index-2026-12-27.png), [ảnh sau index](evidence/quytchin-q2-after-index-2026-12-27.png) |
| 28/12 | Đếm số dòng và kiểm tra kết quả Q2 | Xác nhận dữ liệu nền và đầu ra trước/sau tối ưu | 1,8 | 2 | [Ghi chú baseline](evidence/quytchin-baseline-2026-12-28.md), xác nhận 1.000.000 dòng và output khớp |
| 29/12 | Đo Q2–Q10, mỗi phương án năm lần | Có kế hoạch thực thi, thời gian và kết quả đối chiếu | 2,2 | 7 | [Benchmark Q2](evidence/quytchin-q2-benchmark-2026-12-29.md), [benchmark Q3–Q10](evidence/quytchin-q3-q10-benchmark-2026-12-29.md) |
| 30/12 | Chạy lại Q3–Q10 và chạy đồng thời Q5 | Xác nhận 20 lượt Q5 trả dữ liệu giống nhau | 2,5 | 8 | [Benchmark Q3–Q10](evidence/quytchin-q3-q10-benchmark-2026-12-30.md), [workload bốn workers](evidence/quytchin-concurrent-load-2026-12-30.md), [SQL/TLS/log](evidence/quytchin-sql-tls-rowcount-slowlog-2026-12-30.md) |
| 31/12 | Rà đầu ra SQL và trạng thái RDS | Lưu ảnh và lệnh xác nhận RDS đã dừng | 1,9 | 3 | [Transcript RDS dừng cuối](evidence/quytchin-rds-stopped-final-2026-12-31.md), [ảnh RDS stopped](evidence/aws-2026-12-31-rds-stopped-final.jpg) |
| 01/01 | Đối chiếu log Q1–Q10 và tổng hợp hai lượt Sysbench | Xác nhận đủ 10 sự kiện, thông lượng và độ trễ trên bảng chính | 2,1 | 11 | [Sysbench](evidence/sysbench-million.md) · [Log 10 truy vấn](evidence/slowlog-q1-q10.md) |
| **Tổng** |  |  | **12,0** | **33** |  |

## Kết quả chung

Nhóm hoàn thành báo cáo, sơ đồ kiến trúc và video trình diễn trên AWS Learner Lab. [Bảng Q1–Q10](query-inventory.md) ghi nhận đủ 10 cặp kết quả trùng khớp. [Danh mục minh chứng](evidence/README.md) liên kết các phép đo, ảnh CloudWatch và trạng thái cuối phiên kiểm thử.
