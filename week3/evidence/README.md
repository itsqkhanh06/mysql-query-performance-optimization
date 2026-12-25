# Minh chứng tuần 3

| File | Nội dung |
|---|---|
| [`deployment-status.txt`](deployment-status.txt) | Transcript xác minh CloudFormation/dashboard, cấu hình DB private và inbound SG, cùng trạng thái tài nguyên. |
| [`query-benchmark.txt`](query-benchmark.txt) | TLS, 1M rows, năm mẫu EXPLAIN trước/sau index, index definition, kết quả nhóm status, slow-query settings và CloudWatch event delivery. |
| [`03-cloudwatch-dashboard.png`](03-cloudwatch-dashboard.png) | AWS Console dashboard: metrics và slow-query event mới `02:34:42Z`. |
| [`04-aws-final-status-cli.png`](04-aws-final-status-cli.png) | CloudFormation `CREATE_COMPLETE`; EC2 và RDS đã dừng; RDS private, encrypted; profile EC2. |
| [`05-cloudwatch-log-event-cli.png`](05-cloudwatch-log-event-cli.png) | CloudWatch event mới: thời điểm phát sinh/ingestion, `Query_time` và câu probe `SELECT SLEEP(1.2)`. |
| [`06-rds-security-cli.png`](06-rds-security-cli.png) | Trạng thái RDS, slow-query export và parameter group (`long_query_time=1`, TLS bắt buộc, slow log bật), ingress DB chỉ từ client SG. |
| [`07-benchmark-ssm.png`](07-benchmark-ssm.png) | CloudShell truy vấn SSM benchmark: 1,000,000 rows và EXPLAIN sau index dùng covering index range scan (~16 ms). |

Benchmark đầy đủ, gồm cả năm lần chạy trước/sau và phép so sánh output, nằm trong `query-benchmark.txt`; ảnh benchmark bổ sung minh họa đầu ra SSM thực tế.
