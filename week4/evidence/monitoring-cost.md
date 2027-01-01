# Giám sát và chi phí ngày 01/01/2027

Tài khoản Learner Lab 637423272984, vùng us-east-1.

## Giám sát RDS

CloudWatch đã nhận alarm `mysql-week4-db1-cpu` cho `database-1`. Nhóm chọn ngưỡng CPU trung bình từ 80% trong ba phút liên tiếp để tránh cảnh báo do một đợt tăng ngắn. Khi RDS dừng, dữ liệu thiếu được xử lý bằng `notBreaching`. Theo dõi trạng thái trong CloudWatch, chưa cấu hình SNS.

Từ thư mục week4 có thể áp dụng lại [cấu hình](../monitoring/rds-cpu.json) bằng AWS CLI.

```sh
aws cloudwatch put-metric-alarm --region us-east-1 --cli-input-json file://monitoring/rds-cpu.json
aws cloudwatch describe-alarms --region us-east-1 --alarm-names mysql-week4-db1-cpu --query 'MetricAlarms[].[AlarmName,StateValue,Threshold,EvaluationPeriods]' --output text
aws rds describe-orderable-db-instance-options --region us-east-1 --engine mysql --engine-version 8.4.13 --db-instance-class db.t3.micro --query 'OrderableDBInstanceOptions[].[StorageType,SupportsPerformanceInsights]' --output text
```

Kết quả lúc khởi tạo

```text
mysql-week4-db1-cpu INSUFFICIENT_DATA 80.0 3
gp2 False
gp3 False
io1 False
io2 False
```

Trong lúc SSM báo `InProgress`, lệnh `describe-alarms` trả `mysql-week4-db1-cpu OK 80.0 3`.

Performance Insights chỉ được yêu cầu nếu có hỗ trợ. Cả bốn lựa chọn đều trả về False. Nhóm giữ nguyên db.t3.micro, Enhanced Monitoring tắt, dùng CloudWatch Logs, EXPLAIN ANALYZE và số liệu Sysbench.

## Đối chiếu tháng 12/2026

```sh
aws ce get-cost-and-usage --region us-east-1 --time-period Start=2026-12-01,End=2027-01-01 --granularity DAILY --metrics UnblendedCost --filter '{"Dimensions":{"Key":"RECORD_TYPE","Values":["Usage"]}}' --output json | jq '[.ResultsByTime[].Total.UnblendedCost.Amount|tonumber] | [add, (.[0:-1]|add)]'
```

| Khoản | USD |
|---|---:|
| Usage từ 01 đến hết 30/12 | 2,4862243882 |
| Riêng 31/12, tính bằng hiệu | 0,1657256179 |
| Usage cả tháng | 2,6519500061 |
| [Credit tháng 12](aws-verification-2027-01-01.md) | −2,6519519928 |
| Ròng làm tròn đến cent | 0,00 |

Console Home hiển thị 2,40 USD khi xem ngày 31/12. Chênh lệch với Usage cả tháng là 0,2519500061 USD, lớn hơn Usage riêng ngày 31/12. Do thiếu dữ liệu chi tiết của widget lúc chụp, chưa thể quy toàn bộ chênh lệch cho ngày cuối hay credit. Báo cáo dùng Cost Explorer theo kỳ cố định. Các lượt chạy ngày 01/01 thuộc kỳ tháng 1.
