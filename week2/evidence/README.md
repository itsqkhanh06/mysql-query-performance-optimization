# Minh chứng tuần 2

| Tên file | Nội dung cần chứng minh |
|---|---|
| [`01-rds-instance-configuration.png`](01-rds-instance-configuration.png) | AWS Console: RDS `database-1` Available, MySQL 8.4.13, `db.t3.micro`, storage 20 GiB gp2, Enhanced Monitoring tắt, slow-query export; account `637423272984`, `us-east-1` |
| [`02-rds-connectivity-security-group.png`](02-rds-connectivity-security-group.png) | Thông tin kết nối RDS và DB security group trên AWS Console |
| [`03-db-security-group.png`](03-db-security-group.png) | Inbound TCP 3306 chỉ từ security group EC2 client; account/region |
| [`04-rds-monitoring-limit.png`](04-rds-monitoring-limit.png) | Enhanced Monitoring đã tắt; Database Insights Standard được chọn, Advanced bị khóa trong Learner Lab |
| [`05-rds-slow-query-export.png`](05-rds-slow-query-export.png) | AWS Console: Enhanced Monitoring tắt và slow-query log export được chọn |
| [`06-ec2-client.png`](06-ec2-client.png) | AWS Console: EC2 `i-0dc324b919a49930a` đang chạy; `t3.micro`, VPC/subnet dự án, account `637423272984`, `us-east-1` |
| `07-rds-connectivity` | Kết nối SQL và truy vấn từ EC2 tới RDS (không lộ mật khẩu) |
| [`08-row-count.txt`](08-row-count.txt) | Output PowerShell khi chạy script RDS; xác nhận `row_count = 1000000`, không chứa password |
| [`09-workload-baseline.txt`](09-workload-baseline.txt) | Baseline gồm `SELECT 1`, `EXPLAIN ANALYZE` và `SLEEP(1.2)` |
| [`15-cloudwatch-slowquery-event.png`](15-cloudwatch-slowquery-event.png) | CloudWatch group `/aws/rds/instance/database-1/slowquery`, stream `database-1` và event `SLEEP(1.5)` |
| [`11-ssh-after-lab-restart.txt`](11-ssh-after-lab-restart.txt) | SSH tới EC2 sau khi khởi động lại Learner Lab (`ssh_ok`) và TCP EC2→RDS:3306 (`rds_tcp_ok`) |
| [`12-slow-log-effective-before-reboot.txt`](12-slow-log-effective-before-reboot.txt) | Output MariaDB trước reboot: `slow_query_log=OFF`, `long_query_time=10`, `log_output=FILE`; counter không gán cho truy vấn cụ thể |
| [`13-rds-reboot-console.txt`](13-rds-reboot-console.txt) | AWS Console xác nhận `database-1` Available sau reboot, event `DB instance restarted` |
| [`14-slow-log-effective-after-reboot.txt`](14-slow-log-effective-after-reboot.txt) | Output MariaDB sau reboot: slow query ON, ngưỡng 1 giây; counter tăng 0→1 sau `SLEEP(1.5)` |
| [`15-cloudwatch-slowquery-event.txt`](15-cloudwatch-slowquery-event.txt) | Sự kiện CloudWatch sau probe; hai query time khoảng 1,503 giây |
| [`16-ec2-stopped.png`](16-ec2-stopped.png) | AWS Console: EC2 benchmark client Stopped sau khi thu thập output |
| [`16-rds-temporarily-stopped.png`](16-rds-temporarily-stopped.png) | AWS Console xác nhận RDS `database-1` Stopped temporarily, 0 connections |
| [`16-resource-stop-status.txt`](16-resource-stop-status.txt) | Trạng thái EC2/RDS sau kiểm thử, thời hạn tự khởi động RDS và lưu ý storage/backup vẫn tính phí |
| [`17-ec2-tags.png`](17-ec2-tags.png) | Tags EC2: `Owner=student-team`, `Project=mysql-query-performance-optimization` |
| [`17-rds-tags.png`](17-rds-tags.png) | Tags RDS: `Owner=student-team`, `Project=mysql-query-performance-optimization` |
| [`18-iam-role-profilestatus.txt`](18-iam-role-profile-status.txt) | AWS Console xác nhận `LabInstanceProfile`/`LabRole` đã gắn vào EC2; đồng thời đối chiếu RDS, CloudWatch log và ngân sách Learner Lab |
