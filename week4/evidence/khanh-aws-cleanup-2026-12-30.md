# Xác nhận dừng tài nguyên AWS ngày 30/12/2026

- AWS Academy Learner Lab, account `637423272984`, region `us-east-1`.
- EC2 `i-0dc324b919a49930a`: `stopped`.
- RDS `database-1`: `stopped`.
- Security group của RDS chỉ cho inbound TCP/3306 từ EC2 client security group `sg-0af8a8d8d20b9dac1`; không có dải IPv4 CIDR mở.

Các trạng thái được kiểm tra bằng AWS CLI trong CloudShell sau khi gửi lệnh stop. EC2 chuyển sang `stopped` trước; RDS báo `stopping` trong các lần kiểm tra ban đầu rồi chuyển sang `stopped` ở lần kiểm tra cuối.

Lệnh kiểm tra trạng thái:

```sh
AWS_PAGER='' aws ec2 describe-instances \
  --instance-ids i-0dc324b919a49930a \
  --query 'Reservations[0].Instances[0].State.Name' --output text

AWS_PAGER='' aws rds describe-db-instances \
  --db-instance-identifier database-1 \
  --query 'DBInstances[0].DBInstanceStatus' --output text
```
