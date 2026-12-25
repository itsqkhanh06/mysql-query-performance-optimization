# Week 3 CloudWatch dashboard

`monitoring-dashboard.yaml` provisions a CloudWatch dashboard only. It reads
RDS CPU, connection count, read/write latency and the existing slow-query log
group. It does not create or change RDS, EC2, IAM, security groups, log groups,
or credentials. The dashboard includes the latest 50 events containing
`Query_time:` so the group can inspect slow-query output alongside service metrics.

Deploy in `us-east-1` with the existing DB identifier `database-1` and existing
slow-query log group `/aws/rds/instance/database-1/slowquery`. Confirm that the
log group exists first. Apply `Project` and `Owner` tags as defined in the
template. Capture the CloudFormation stack event and rendered dashboard as
unaltered console screenshots; if the stack fails, record the error instead of
claiming it was deployed.

Before running SQL, compare the unindexed plan in `../rds/01-before.sql` with the
indexed plan in `../rds/03-after.sql`, using the same data and TLS-verified client
connection. The proposed index is in `../rds/02-add-index.sql`; inspect `SHOW
INDEX` first and do not create it twice.

To deploy from a machine with the Learner Lab AWS CLI session, use:

```sh
aws sts get-caller-identity
aws cloudformation deploy \
  --region us-east-1 \
  --template-file week3/cloudformation/monitoring-dashboard.yaml \
  --stack-name mysql-query-performance-week3-monitoring \
  --parameter-overrides DBInstanceIdentifier=database-1 SlowQueryLogGroup=/aws/rds/instance/database-1/slowquery \
  --tags Project=mysql-query-performance-optimization Owner=student-team
```

Verify the stack reaches `CREATE_COMPLETE`, then open the dashboard output and
confirm the log widget returns slow-query events. Do not call the stack deployed
until both checks succeed.
