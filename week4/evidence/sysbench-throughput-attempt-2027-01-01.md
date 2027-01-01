# Sysbench / throughput check — 2027-01-01

## Kết quả

Sysbench throughput chưa chạy được trong lượt kiểm tra này. Không có TPS, QPS hay latency benchmark mới để đưa vào bảng kết quả.

## Lượt kiểm tra AWS

- Region: `us-east-1`
- AWS account: `637423272984`
- EC2 benchmark client: `i-0dc324b919a49930a` (`t3.micro`, Amazon Linux 2023)
- RDS: `database-1` (MySQL 8.4.13, `db.t3.micro`)
- EC2 SSM agent trả `Online`.
- EC2 và RDS được yêu cầu khởi động. RDS giữ trạng thái `starting` rồi `configuring-enhanced-monitoring` hơn 10 phút trước khi chuyển `available`.
- Lệnh cài thử `sudo dnf install -y sysbench` qua SSM thất bại: Amazon Linux 2023 mặc định không có gói `sysbench` (`No match for argument: sysbench`). Vì vậy chưa cài gói ngoài, chưa tạo bảng benchmark và chưa chạy tải sysbench.
- Không ghi nhận workload throughput mới. Workload Q5 4 workers × 5 lượt đã có trước đó và vẫn chỉ là tải đồng thời ngắn.

## Cleanup

Sau khi RDS chuyển `available`, lệnh dừng RDS trả trạng thái `stopping`. EC2 chuyển từ `running` qua `stopping` tới `stopped`. CLI cuối phiên tiếp tục ghi RDS `stopping`; cần xác nhận thêm một lần sau khi quá trình dừng hoàn tất.

## Transcript CLI

```text
aws sts get-caller-identity
Account: 637423272984

aws rds start-db-instance --region us-east-1 --db-instance-identifier database-1
DBInstanceStatus: starting

aws rds describe-db-instances --region us-east-1 --db-instance-identifier database-1
Observed status: starting
Observed status later: configuring-enhanced-monitoring
Observed status later: available

aws ssm describe-instance-information --region us-east-1 --filters Key=InstanceIds,Values=i-0dc324b919a49930a
PingStatus: Online

aws ssm send-command --region us-east-1 --instance-ids i-0dc324b919a49930a \
  --document-name AWS-RunShellScript --parameters 'commands=["sudo dnf install -y sysbench"]'
Status: Failed
Output: No match for argument: sysbench

aws rds stop-db-instance --region us-east-1 --db-instance-identifier database-1
DBInstanceStatus: stopping

aws ec2 stop-instances --region us-east-1 --instance-ids i-0dc324b919a49930a
Final checked state: stopped
```

The trial produced no benchmark measurements. Existing report values remain unchanged.
