# AWS cost and cleanup review — 2026-12-31

## Observed in AWS Console

- Account ID: `6374-2327-2984`
- Region: US East (N. Virginia), `us-east-1`
- Observed at: 2026-12-31, approximately 04:04 UTC / 11:04 UTC+7
- Learner Lab was started through `Start Lab` and showed status `Ready` before opening AWS.
- EC2 instance `i-0dc324b919a49930a` (`t3.micro`) was found `Running`. A normal stop was requested. The EC2 Instances page subsequently showed the instance as `Stopped`.
- RDS dashboard showed `0` DB instances in `us-east-1`; no live RDS instance was available to verify as stopped during this review.
- AWS Console Home showed current-month cost of `$2.40` and forecast data unavailable.
- Cost Explorer was set to 2026-12-01 through 2026-12-31, monthly granularity, grouped by service. Both `Net unblended costs` and `Unblended costs` displayed `-$0.00`. The page states that current-period charges are estimates and can differ from the final statement.
- The Learner Lab header showed `$2.4 of $50` used.

## Interpretation

Cost Explorer remained at `-$0.00` after switching from net unblended to unblended costs, while Console Home showed `$2.40`. The available console view therefore does not establish a final December cost. The RDS page showed no DB instances, so this check does not establish a stopped RDS state. EC2 cleanup is verified as `Stopped` after the stop request.

## Evidence limitation

This note records the visible AWS Console observations. No screenshot file was saved into the repository during this review. It is not a replacement for a screenshot showing account, region, time, and resource state.
