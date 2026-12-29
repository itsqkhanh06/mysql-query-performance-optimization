# Kiểm tra CloudWatch ngày 29/12/2026

## Phạm vi

- AWS account: `637423272984`
- Region: `us-east-1`
- Dashboard: `mysql-query-performance-week3`
- Log group: `/aws/rds/instance/database-1/slowquery`
- RDS: `database-1`

## Kết quả

- Dashboard tải được hai widget metric: CPU utilization/active connections và read/write latency. Có dữ liệu metric RDS trong khoảng hiển thị 6 giờ.
- Widget Logs Insights `Recent slow-query log events` hiển thị truy vấn probe `SELECT SLEEP(2)` tại `2026-12-29T08:03:13.634Z`, `Query_time=2.002410` giây, `Rows_examined=1`.
- Log group cũng hiển thị sự kiện `SELECT COUNT(*) AS row_count FROM query_perf.bench_records` lúc `2026-12-29T07:58:08.779Z`, thời gian `1.419102` giây.
- Probe được gửi từ EC2 qua SSM; lệnh `SELECT SLEEP(2)` trả `0` và SSM invocation hoàn tất với trạng thái `Success`.

Ảnh dashboard: [metric RDS và slow-query events](khanh-cloudwatch-dashboard-2026-12-29.png). Ảnh cleanup CloudShell: [trạng thái EC2/RDS](khanh-cleanup-2026-12-29.png).

## Dọn tài nguyên

Sau khi lấy kết quả, AWS CLI gửi lệnh dừng EC2 `i-0dc324b919a49930a` và RDS `database-1`. Lúc `2026-12-29T08:12:01Z`, AWS CLI xác nhận account `637423272984`, region `us-east-1`, EC2 `stopped` và RDS `stopped`. Ảnh trạng thái cuối: [CloudShell](khanh-cleanup-2026-12-29.png).

## Phạm vi xác nhận

Kết quả này xác nhận metric và slow-query log event trên dashboard. TLS, security group và tags đã có ghi nhận ngày 28/12, nhưng không được kiểm tra lại toàn bộ trong phiên ngày 29/12. Enhanced Monitoring/Performance Insights cũng không được kiểm tra lại hôm nay.
