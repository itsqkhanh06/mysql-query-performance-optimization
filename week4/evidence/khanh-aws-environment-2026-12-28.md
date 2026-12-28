# Khánh — AWS environment and security check, 28/12/2026

AWS Academy Learner Lab in `us-east-1`, account shown in Console: `6374-2327-2984`.

| Check | Observed result |
|---|---|
| EC2 | `i-0dc324b919a49930a`, `t3.micro`, `Stopped` after benchmark, profile `LabInstanceProfile` |
| RDS | `database-1`, MySQL, available, `db.t3.micro`, not public |
| Enhanced Monitoring | `MonitoringInterval=0` |
| Performance Insights | `False` |
| CloudWatch Logs | `/aws/rds/instance/database-1/slowquery` exists, stored bytes `2181` at inspection |
| Admin path | SSM Session Manager connected to EC2 |
| Security Groups | EC2 has `mysql-query-performance-ssh-admin` and `mysql-query-performance-client`; RDS TCP 3306 ingress allows `mysql-query-performance-client` |
| TLS | MySQL reported cipher `TLS_AES_256_GCM_SHA384` using the CA bundle and server certificate verification |

After the benchmark, stop requests were sent for EC2 and RDS. AWS Console later confirmed EC2 `Stopped` and RDS `Stopped temporarily`. The available cleanup screenshot captures the CLI response at request time: EC2 `running` to `stopping`, and RDS `stopping`. See [AWS CLI cleanup screenshot](khanh-aws-cleanup-2026-12-28.png) and [RDS/CloudShell status screenshot](khanh-rds-stopping-2026-12-28.png).
