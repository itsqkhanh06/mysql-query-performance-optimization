# Kiểm tra CloudWatch ngày 29/12/2026

## Phạm vi

- AWS account: `637423272984`
- Region: `us-east-1`
- Dashboard: `mysql-query-performance-week3`
- Log group: `/aws/rds/instance/database-1/slowquery`
- RDS: `database-1`

## Rà soát quyền truy cập và cấu hình

AWS CLI lúc `2026-12-29T08:14:37Z` xác nhận EC2 dùng `LabInstanceProfile`; RDS không public (`PubliclyAccessible=false`), Enhanced Monitoring tắt (`MonitoringInterval=0`) và Performance Insights tắt. Inbound TCP 3306 của SG RDS chỉ nhận từ client SG `sg-0af8a8d8d20b9dac1`, không có CIDR. SSH TCP 22 của SG admin chỉ cho phép ba địa chỉ `/32` đã cấu hình. Ảnh: [IAM profile, RDS và security groups](khanh-security-2026-12-29.png).

## Kết quả

- Dashboard tải được hai widget metric: CPU utilization/active connections và read/write latency. Có dữ liệu metric RDS trong khoảng hiển thị 6 giờ.
- Widget Logs Insights `Recent slow-query log events` hiển thị truy vấn probe `SELECT SLEEP(2)` tại `2026-12-29T08:03:13.634Z`, `Query_time=2.002410` giây, `Rows_examined=1`.
- Log group cũng hiển thị sự kiện `SELECT COUNT(*) AS row_count FROM query_perf.bench_records` lúc `2026-12-29T07:58:08.779Z`, thời gian `1.419102` giây.
- Probe được gửi từ EC2 qua SSM; lệnh `SELECT SLEEP(2)` trả `0` và SSM invocation hoàn tất với trạng thái `Success`.

Ảnh dashboard: [metric RDS và slow-query events](khanh-cloudwatch-dashboard-2026-12-29.png). Ảnh cleanup CloudShell: [trạng thái EC2/RDS](khanh-cleanup-2026-12-29.png).

## Dọn tài nguyên

Sau khi lấy kết quả, AWS CLI gửi lệnh dừng EC2 `i-0dc324b919a49930a` và RDS `database-1`. Lúc `2026-12-29T08:12:01Z`, AWS CLI xác nhận account `637423272984`, region `us-east-1`, EC2 `stopped` và RDS `stopped`. Ảnh trạng thái cuối: [CloudShell](khanh-cleanup-2026-12-29.png).

## Phạm vi xác nhận

Kết quả này xác nhận metric, slow-query log event, IAM instance profile, RDS exposure/monitoring settings và inbound security groups. TLS và resource tags chưa được kiểm tra lại trong phiên ngày 29/12.

## Rà soát bổ sung lúc 11:29 UTC

CloudShell xác nhận stack `mysql-query-performance-week3-monitoring` ở `CREATE_COMPLETE`, dashboard `mysql-query-performance-week3` và log group `/aws/rds/instance/database-1/slowquery` còn tồn tại. Lệnh liệt kê alarm trả về `0`; template `week3/cloudformation/monitoring-dashboard.yaml` chỉ tạo dashboard, không khai báo alarm. Stack và RDS `database-1` đều có tags `Project=mysql-query-performance-optimization` và `Owner=student-team`. RDS đang `rebooting` tại lần kiểm tra cuối, nên chưa coi là sẵn sàng benchmark.

Ảnh transcript AWS CLI: [kiểm tra dashboard, log group, alarm, stack, tags và thời gian](khanh-cloudwatch-audit-2026-12-29.png).
