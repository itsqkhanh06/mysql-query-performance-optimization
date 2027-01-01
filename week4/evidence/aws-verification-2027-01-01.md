# AWS verification — 2027-01-01

Region: `us-east-1` (N. Virginia)  
AWS account: `637423272984`  
Instance profile: `LabInstanceProfile`  
EC2: `i-0dc324b919a49930a`  
RDS: `database-1`

CloudShell UTC clock at the start of the session: `2027-01-01 04:34:35 UTC`.

## Checks performed

| Check | Result |
|---|---|
| EC2 instance | `t3.micro`; Systems Manager agent `3.3.5828.0`; ping status `Online` |
| RDS | MySQL `8.4.13`, `db.t3.micro`, private, status `available` before cleanup |
| Enhanced Monitoring | Disabled; `MonitoringInterval=0` |
| Performance Insights | Disabled. `describe-orderable-db-instance-options` reported `SupportsPerformanceInsights=False` for MySQL 8.4.13 / `db.t3.micro` in this region |
| CloudWatch export | RDS `EnabledCloudwatchLogsExports` contains `slowquery` |
| Database row count | Exact `COUNT(*)` on `query_perf.bench_records` returned `1000000` |
| Indexes | `PRIMARY(id)`, `idx_bench_account_created_status_amount(account_id, created_at, status, amount)`, and `idx_bench_category_created_status_amount(category_id, created_at, status, amount)` |
| TLS | Session cipher returned `TLS_AES_256_GCM_SHA384` |
| SSM | EC2 registered `Online` before shutdown |
| CloudFormation | `mysql-query-performance-week3-monitoring` returned `CREATE_COMPLETE` |
| Dashboard | `mysql-query-performance-week3` exists; last modification shown as `2026-12-25T01:31:35+00:00` |
| Dashboard tags | `Project=mysql-query-performance-optimization`, `Owner=student-team` |
| Slow-query log group tags | Added and verified the same `Project` and `Owner` tags |
| Slow-query log retention | Set to 30 days; `StoredBytes=5138` |
| Slow-query probe | The first `SELECT SLEEP(2)` returned through SSM, but its first log query returned `[]`. A follow-up `SELECT SLEEP(3) AS log_probe` completed through SSM with `Status=Success` and output `log_probe` / `0`; CloudWatch later recorded it at `2027-01-01T05:13:41.006139Z` with `Query_time=3.000286`. This confirms slow-query delivery to CloudWatch after ingest delay. |
| Cost Explorer, Dec 2026 | Grouping by record type returned Usage `2.6519500061 USD` and Credit `-2.6519519928 USD`, leaving `-0.0000019867 USD` across unblended, net unblended, and amortized totals. Usage-only grouping by service reported RDS `1.5060115875 USD`, AmazonCloudWatch `0.6666903284 USD`, EC2 - Other `0.3010777142 USD`, EC2 Compute `0.119640456 USD`, VPC `0.05813472 USD`, KMS `0.000249 USD`, S3 `0.0001212 USD`, Secrets Manager `0.000005 USD`, and CloudWatch Events `0.00002 USD`. This explains why the Cost Explorer net is near zero after credits. The exact earlier Console Home `$2.40` versus Cost Explorer Usage `$2.65195` difference is not reconciled; the Home display was a point-in-time current-month figure and is not the same metric/cutoff. |

## CLI transcript summary

```text
aws sts get-caller-identity
Account: 637423272984

aws ssm describe-instance-information --filters Key=InstanceIds,Values=i-0dc324b919a49930a
Id: i-0dc324b919a49930a
Ping: Online
Platform: Amazon Linux
Agent: 3.3.5828.0

mysql: SELECT COUNT(*) FROM query_perf.bench_records;
1000000

mysql: SHOW INDEX FROM query_perf.bench_records;
PRIMARY(id)
idx_bench_account_created_status_amount(account_id,created_at,status,amount)
idx_bench_category_created_status_amount(category_id,created_at,status,amount)

mysql: SHOW SESSION STATUS WHERE Variable_name=CHAR(83,115,108,95,99,105,112,104,101,114);
Ssl_cipher TLS_AES_256_GCM_SHA384

aws logs describe-log-groups --log-group-name-prefix /aws/rds/instance/database-1/slowquery
Retention: 30
StoredBytes: 5138

aws logs list-tags-for-resource --resource-arn arn:aws:logs:us-east-1:637423272984:log-group:/aws/rds/instance/database-1/slowquery
Owner: student-team
Project: mysql-query-performance-optimization

aws ssm send-command --instance-ids i-0dc324b919a49930a --document-name AWS-RunShellScript
--parameters 'commands=["mysql --defaults-extra-file=/home/ec2-user/.my.cnf -e \"SELECT SLEEP(3) AS log_probe\""]'
CommandId: 30475aa1-5757-493c-88fc-55eaaf632efc

aws ssm get-command-invocation --command-id 30475aa1-5757-493c-88fc-55eaaf632efc --instance-id i-0dc324b919a49930a
Status: Success
Output: log_probe / 0

aws logs filter-log-events --log-group-name /aws/rds/instance/database-1/slowquery --start-time 1798757315089
Event: 2027-01-01T05:13:41.006139Z, Query_time=3.000286, SELECT SLEEP(3) AS log_probe

aws ce get-cost-and-usage --time-period Start=2026-12-01,End=2027-01-01 --granularity MONTHLY --metrics UnblendedCost NetUnblendedCost AmortizedCost
UnblendedCost: -0.0000019867 USD
NetUnblendedCost: -0.0000019867 USD
AmortizedCost: -0.0000019867 USD
Grouped EC2 - Other: 0.0000023942 USD
Grouped Amazon Relational Database Service: -0.0000000001 USD
Grouped AmazonCloudWatch: -0.0000019516 USD

aws ce get-cost-and-usage --time-period Start=2026-12-01,End=2027-01-01 --granularity MONTHLY --metrics UnblendedCost NetUnblendedCost AmortizedCost --group-by Type=DIMENSION,Key=RECORD_TYPE
Usage: 2.6519500061 USD
Credit: -2.6519519928 USD
Net total: -0.0000019867 USD

aws ce get-cost-and-usage --time-period Start=2026-12-01,End=2027-01-01 --granularity MONTHLY --metrics UnblendedCost --filter '{"Dimensions":{"Key":"RECORD_TYPE","Values":["Usage"]}}' --group-by Type=DIMENSION,Key=SERVICE
RDS usage: 1.5060115875 USD
AmazonCloudWatch usage: 0.6666903284 USD
EC2 - Other usage: 0.3010777142 USD
EC2 Compute usage: 0.119640456 USD
VPC usage: 0.05813472 USD
KMS usage: 0.000249 USD
S3 usage: 0.0001212 USD
Secrets Manager usage: 0.000005 USD
CloudWatch Events usage: 0.00002 USD
```

The `COUNT(*)`, index, TLS and SSM commands were run through AWS Systems Manager on the EC2 instance. The MySQL defaults file was used locally on EC2; its contents were not printed.

## Cleanup

Stop requests were sent to EC2 and RDS after the checks.

```text
aws rds describe-events --source-type db-instance --source-identifier database-1
DB instance shutdown: 2027-01-01T04:40:56.158000+00:00
DB instance stopped: 2027-01-01T04:47:13.733000+00:00

Final CLI check at 2027-01-01 04:51:33 UTC
AWS account: 637423272984
EC2 i-0dc324b919a49930a: stopped
RDS database-1: stopped
```

Both resources are confirmed stopped. The final status and the RDS stop event are recorded in this transcript.

## Recheck after Learner Lab was reopened

The Console tab from the earlier session had expired. Following the established sequence (`Start Lab` → wait for ready → `AWS`) opened a fresh Console session in account `637423272984`, region `us-east-1`. EC2 and RDS were started for the SSM/MySQL/CloudWatch probe, then stop requests were sent to both.

```text
aws rds stop-db-instance --db-instance-identifier database-1
Status: stopping
aws ec2 stop-instances --instance-ids i-0dc324b919a49930a
State: stopping

Final CLI check at 2027-01-01 05:19:02 UTC
AWS account: 637423272984
EC2 i-0dc324b919a49930a: stopped
RDS database-1: stopped
```

The follow-up CloudWatch event and final stopped states supersede the earlier empty log query and the earlier 04:51 status snapshot.

