# Minh chứng tuần 3

| File | Nội dung |
|---|---|
| [`deployment-status.txt`](deployment-status.txt) | Transcript xác minh CloudFormation/dashboard, cấu hình DB private và inbound SG, cùng các lần khởi động/poll tài nguyên ngày 25/12 |
| [`query-benchmark.txt`](query-benchmark.txt) | TLS/login verification, 1M row count, năm mẫu EXPLAIN trước/sau index, index definition, kết quả nhóm status, slow-query settings và giới hạn CloudWatch event delivery |
| [`03-cloudwatch-dashboard.png`](03-cloudwatch-dashboard.png) | Ảnh AWS Console dashboard chụp 2026-12-25 02:36:38 UTC; hiển thị account, region, dashboard metrics và event probe mới `02:34:42Z`. Đã cắt phần Chrome address/tab; nội dung dashboard giữ nguyên. |

Dashboard được mở trong AWS Console để kiểm tra widget CPU/connection, latency và slow-query events; sau lần refresh, widget hiển thị probe mới của tuần 3 ở dòng đầu. Benchmark SQL tuần 3 đã chạy; median giảm 357 ms xuống 16.2 ms và kết quả grouped khớp giữa index/full scan. AWS CLI `filter-log-events` cũng trả event mới; chi tiết nằm trong `deployment-status.txt` và `query-benchmark.txt`. Ảnh console chỉ cắt phần Chrome tabs/address bar, không chỉnh nội dung dashboard.
