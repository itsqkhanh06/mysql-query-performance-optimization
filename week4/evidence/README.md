# Danh mục minh chứng tuần 4

| Nhóm | Tệp minh chứng | Nội dung xác nhận |
|---|---|---|
| Kiểm tra truy vấn ngày đầu | [`day1-aws-query-check.md`](day1-aws-query-check.md) | Output kiểm tra AWS và truy vấn đầu tuần |
| Baseline | [`quytchin-baseline-2026-12-28.md`](quytchin-baseline-2026-12-28.md) | Dữ liệu, schema và kết quả baseline ngày 28/12 |
| AWS foundation | [`khanh-aws-environment-2026-12-28.md`](khanh-aws-environment-2026-12-28.md) | EC2/RDS, kết nối, TLS, log và cấu hình nền |
| Security và monitoring | [`khanh-security-2026-12-29.png`](khanh-security-2026-12-29.png), [`khanh-cloudwatch-2026-12-29.md`](khanh-cloudwatch-2026-12-29.md) | IAM profile, RDS exposure, security groups, CloudWatch metrics/logs |
| Tags và CloudFormation | [`khanh-cloudwatch-audit-2026-12-29.png`](khanh-cloudwatch-audit-2026-12-29.png), [`khanh-cloudwatch-dashboard-2026-12-29.png`](khanh-cloudwatch-dashboard-2026-12-29.png) | Stack state, dashboard, log group, tags và nội dung dashboard |
| Q2 benchmark | [`quytchin-q2-benchmark-2026-12-29.md`](quytchin-q2-benchmark-2026-12-29.md), [`quytchin-q2-benchmark-2026-12-29.png`](quytchin-q2-benchmark-2026-12-29.png) | Năm mẫu trước/sau, EXPLAIN và output đối chiếu |
| Q3–Q10 benchmark | [`quytchin-q3-q10-benchmark-2026-12-30.md`](quytchin-q3-q10-benchmark-2026-12-30.md), [`aws-2026-12-30-benchmark.jpg`](aws-2026-12-30-benchmark.jpg) | Năm mẫu mỗi phía, median, rows examined, output và kết quả 30/12 |
| Workload đồng thời | [`quytchin-concurrent-load-2026-12-30.md`](quytchin-concurrent-load-2026-12-30.md) | Bốn worker, năm lượt mỗi worker, kết quả Q5 và thời gian từng lượt |
| Validation sau khi mở lab | [`quytchin-rds-q5-post-start-validation-2026-12-30.md`](quytchin-rds-q5-post-start-validation-2026-12-30.md) | Một SELECT Q5 thành công; ghi rõ các worker 0 lượt không tính là workload |
| Slow-query event | [`aws-2026-12-30-cloudwatch-slowquery.png`](aws-2026-12-30-cloudwatch-slowquery.png) | Probe và truy vấn chậm xuất hiện trong CloudWatch Logs |
| Q1–Q10 đồng thời | [Bảng log](slowlog-q1-q10.md), [SSM](slowlog-detail-2027-01-01.jpg), [CloudWatch](slowlog-events-2027-01-01.jpg), [cleanup](slowlog-stop-2027-01-01.jpg) | 10 mã khác nhau vượt ngưỡng 1 giây khi chạy đồng thời |
| Dashboard và metrics | [`aws-2026-12-30-dashboard-after-load.png`](aws-2026-12-30-dashboard-after-load.png), [`aws-2026-12-30-metrics.jpg`](aws-2026-12-30-metrics.jpg), [`aws-2026-12-30-metrics.png`](aws-2026-12-30-metrics.png) | Widget dashboard và metric RDS sau workload; ảnh PNG được crop trực tiếp để bỏ thanh trình duyệt và dải debug |
| End-to-end | [`aws-2026-12-30-end-to-end.png`](aws-2026-12-30-end-to-end.png) | Kết nối TLS và cấu hình khi RDS đang chạy để kiểm thử; không dùng ảnh này làm bằng chứng cleanup cuối |
| Khởi động phiên kiểm thử | [`aws-status-2026-12-29.png`](aws-status-2026-12-29.png) | CloudShell ghi account, UTC time, EC2/RDS status trước phiên và xác nhận lệnh start RDS được gửi; đây không phải trạng thái cuối phiên |
| Cleanup | [`khanh-aws-cleanup-2026-12-30.md`](khanh-aws-cleanup-2026-12-30.md) | CLI ghi trạng thái EC2/RDS dừng sau benchmark ngày 30/12; lần mở lại gần nhất Console xác nhận EC2 `Stopped` và RDS `Stopped temporarily` |
| Ảnh RDS dừng cuối | [`quytchin-rds-stopped-final-2026-12-30.md`](quytchin-rds-stopped-final-2026-12-30.md), [`aws-2026-12-30-rds-stopped-final.jpg`](aws-2026-12-30-rds-stopped-final.jpg) | Ảnh AWS Console chụp sau kiểm tra cuối, hiển thị `database-1` `Stopped temporarily`, Account ID và region |
| SQL, TLS, row count và slow log | [`quytchin-sql-tls-rowcount-slowlog-2026-12-30.md`](quytchin-sql-tls-rowcount-slowlog-2026-12-30.md) | TLS, 1.000.000 dòng, cấu hình slow log và probe được ghi nhận; probe không tính là benchmark |
| Xác minh tích hợp và trạng thái cuối | [`khanh-aws-integration-final-2026-12-30.md`](khanh-aws-integration-final-2026-12-30.md) | Learner Lab flow, LabRole/SSM, cấu hình bảo mật và trạng thái RDS Console sau kiểm tra |
| Chi phí | [`aws-cost-explorer-2026-12-30.md`](aws-cost-explorer-2026-12-30.md) | Cost Explorer ước tính kỳ tháng 12/2026 là $2.22; AWS nêu rõ đây chưa phải số cuối kỳ |
| Kiểm tra chi phí và cleanup 31/12–01/01 | [`khanh-aws-cost-cleanup-2026-12-31.md`](khanh-aws-cost-cleanup-2026-12-31.md), [`aws-verification-2027-01-01.md`](aws-verification-2027-01-01.md), [`aws-2026-12-31-ec2-stopped.jpg`](aws-2026-12-31-ec2-stopped.jpg), [`quytchin-rds-stopped-final-2026-12-31.md`](quytchin-rds-stopped-final-2026-12-31.md), [`aws-2026-12-31-rds-stopped-final.jpg`](aws-2026-12-31-rds-stopped-final.jpg) | EC2 `Stopped`, RDS `Stopped temporarily`; Cost Explorer tách Usage `$2.6519500061`, Credit `-$2.6519519928`, ròng `-$0.0000019867` |
| AWS verification 01/01 | [`aws-verification-2027-01-01.md`](aws-verification-2027-01-01.md) | Xác nhận row count, indexes, TLS, SSM, PI support, dashboard/stack, log group tags/retention và slow-query event lúc 05:13:41 UTC và mốc dừng phiên đầu 05:19:02 UTC |
| Alarm và chi phí | [Đối chiếu AWS](monitoring-cost.md) | CPU, hỗ trợ PI và Usage theo ngày |
| Chi phí tuần 1–4 | [Ảnh CloudShell](cost-weeks-2027-01-01.jpg) | Usage và Credit tạm tính, ngày 01/01 chưa có nhóm phí |
| Sysbench throughput 01/01 | [`sysbench-throughput-attempt-2027-01-01.md`](sysbench-throughput-attempt-2027-01-01.md) | Sysbench 1.1.0, workload read-only 60 giây, TPS/QPS/latency, TLS và cleanup bảng thử |
| Tải trên bảng chính | [Sysbench 180 giây](sysbench-million.md) | 1.000.000 dòng, 462.431 SELECT, CPU và latency |
| Sysbench 01/01 | [Ảnh kết quả SSM](sysbench-million-2027-01-01.jpg) | 1.000.000 dòng, 462.431 lượt đọc trong 180 giây, p95 1,64 ms |
| CloudWatch 01/01 | [Ảnh alarm CPU](cloudwatch-cpu-alarm-2027-01-01.jpg) | Trạng thái OK, ngưỡng 80% trong 3 kỳ 60 giây |
| Dừng tài nguyên 01/01 | [Ảnh EC2 và RDS](ec2-rds-stopped-2027-01-01.jpg) | Kiểm tra lại lúc 07:19:43 UTC, cả hai đều stopped |

## Cách đọc bộ minh chứng

- Transcript có thể kiểm tra lại; ảnh minh họa các trang AWS Console/CloudShell tương ứng.
- Kết quả ngày 29/12 và 30/12 được giữ riêng. Bảng tổng hợp dùng lượt chạy Q3–Q10 mới nhất ngày 30/12.
- Workload Q5 bốn worker là phép thử ngắn; Sysbench là lượt đo throughput riêng.
- Sysbench 1.1.0 đã chạy 60 giây sau khi đồng bộ binary và Lua scripts build từ GitHub; chỉ kết quả run sạch được ghi nhận.
- `quytchin-rds-q5-post-start-validation-2026-12-30.md` là một truy vấn đọc dữ liệu sau khi mở lab, không phải lượt benchmark đồng thời.
- `aws-verification-2027-01-01.md` ghi lần lọc đầu trả rỗng và lần probe tiếp theo có event CloudWatch sau độ trễ ingest; trạng thái cleanup sau đó được xác nhận bằng CLI.
- Tệp ảnh raw hoặc ảnh chưa được liên kết trong nội dung báo cáo không được xem là bằng chứng kết quả mới.
- Video demo chưa có trong repo; kịch bản dự kiến nằm ở [`../demo-script.md`](../demo-script.md).
