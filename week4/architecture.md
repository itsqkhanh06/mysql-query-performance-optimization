# Sơ đồ kiến trúc triển khai và kiểm thử tuần 4

Sơ đồ mô tả luồng đã có minh chứng trong AWS Learner Lab tại `us-east-1`. EC2 chạy benchmark client và kết nối RDS trong VPC dự án. Truy cập vận hành dùng AWS Systems Manager với instance profile do Learner Lab cấp.

```mermaid
flowchart LR
  Student[Thành viên nhóm]
  Lab[AWS Academy Learner Lab<br/>Start Lab → AWS Console]
  SSM[AWS Systems Manager<br/>Run Command]
  EC2[EC2 benchmark client<br/>i-0dc324b919a49930a<br/>t3.micro · LabInstanceProfile]
  RDS[RDS MySQL database-1<br/>db.t3.micro · private<br/>query_perf.bench_records · 1M rows]
  ClientSG[EC2 client security group]
  DbSG[RDS security group<br/>TCP 3306 only from Client SG]
  SlowLog[RDS slow-query log]
  CWLogs[CloudWatch Logs<br/>/aws/rds/instance/database-1/slowquery]
  Dashboard[CloudWatch dashboard<br/>mysql-query-performance-week3]
  CFN[CloudFormation stack<br/>dashboard template]
  Evidence[Transcript, screenshots,<br/>query inventory and report]

  Student --> Lab
  Lab --> SSM
  SSM --> EC2
  EC2 -->|MySQL over TLS · TCP 3306| RDS
  ClientSG -. constrains source .-> DbSG
  RDS -->|CPUUtilization| Alarm[CloudWatch Alarm mysql-week4-db1-cpu]
  RDS --> SlowLog
  SlowLog --> CWLogs
  RDS -->|CPU, connections, read/write latency| Dashboard
  CWLogs --> Dashboard
  CFN -. provisions dashboard .-> Dashboard
  SSM --> Evidence
  Dashboard --> Evidence
```

## Ghi chú cấu hình

- EC2 là máy chạy MySQL client và workload; không có giao diện web trong phạm vi sản phẩm.
- RDS không public. Inbound DB port 3306 được giới hạn theo security group của EC2 client.
- Kết nối benchmark xác nhận TLS `TLS_AES_256_GCM_SHA384`.
- `LabInstanceProfile`/`LabRole` do Learner Lab cung cấp; không tạo IAM role riêng.
- CloudFormation tuần 3 tạo dashboard. Tuần 4 bổ sung [alarm CPU](monitoring/rds-cpu.json) qua AWS CLI cho RDS database-1. CloudWatch chuyển sang ALARM khi CPU trung bình đạt từ 80% trong ba phút liên tiếp.
- Performance Insights không khả dụng trên cấu hình RDS của lab. Nhóm tắt Enhanced Monitoring theo yêu cầu đề tài.
- Sơ đồ phản ánh luồng dịch vụ, không khẳng định các tài nguyên đang chạy liên tục. EC2 và RDS được dừng sau các phiên kiểm thử để hạn chế chi phí.
