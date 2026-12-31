# AWS cost and cleanup review — 2026-12-31

## Observed in AWS Console

- Account ID: `6374-2327-2984`
- Region: US East (N. Virginia), `us-east-1`
- Observed at: 2026-12-31, approximately 04:04 UTC / 11:04 UTC+7; EC2 status screenshot captured at 10:59 GMT+7
- Learner Lab was started through `Start Lab` and showed status `Ready` before opening AWS.
- EC2 instance `i-0dc324b919a49930a` (`t3.micro`) was found `Running`. A normal stop was requested. The EC2 Instances page subsequently showed the instance as `Stopped`; the [saved AWS Console screenshot](aws-2026-12-31-ec2-stopped.jpg) shows the instance ID, account ID, and region.
- At approximately `04:18 UTC` (`11:18 GMT+7`), the fully loaded RDS Console page showed `database-1` with status `Stopped temporarily`; the [RDS detail screenshot](aws-2026-12-31-rds-stopped-final.jpg) records the final status.
- AWS Console Home showed current-month cost of `$2.40` and forecast data unavailable.
- Cost Explorer was set to 2026-12-01 through 2026-12-31, monthly granularity, grouped by service. Both `Net unblended costs` and `Unblended costs` displayed `-$0.00`. The page states that current-period charges are estimates and can differ from the final statement.
- The Learner Lab header showed `$2.4 of $50` used.

## Interpretation

Cost Explorer remained at `-$0.00` after switching from net unblended to unblended costs, while Console Home showed `$2.40`. The available console view therefore does not establish a final December cost. RDS `database-1` was confirmed `Stopped temporarily` in the fully loaded detail page. EC2 cleanup is verified as `Stopped` after the stop request.

## Evidence

The [EC2 screenshot](aws-2026-12-31-ec2-stopped.jpg) shows account ID, region, instance ID, and `Stopped` status. The [RDS screenshot](aws-2026-12-31-rds-stopped-final.jpg) shows account ID, region, DB identifier, and `Stopped temporarily` status.
