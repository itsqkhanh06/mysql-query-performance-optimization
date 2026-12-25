# Minh chứng tuần 3

| File | Nội dung |
|---|---|
| [`deployment-status.txt`](deployment-status.txt) | Transcript xác minh CloudFormation/dashboard, cấu hình DB private và inbound SG, cùng các lần khởi động/poll tài nguyên ngày 25/12 |
| [`query-benchmark.txt`](query-benchmark.txt) | TLS/login verification, 1M row count, năm mẫu EXPLAIN trước/sau index, index definition, kết quả nhóm status, slow-query settings và giới hạn CloudWatch event delivery |

Dashboard được mở trong AWS Console để kiểm tra widget CPU/connection, latency và slow-query events; widget hiển thị probe đã có từ 17/12. Benchmark SQL tuần 3 đã chạy; median giảm 357 ms xuống 16.2 ms và kết quả grouped khớp giữa index/full scan. Probe tuần 3 làm counter `Slow_queries` tăng, nhưng event mới chưa thấy trong CloudWatch lúc kiểm tra. Transcript nêu rõ giới hạn này. Chưa lưu ảnh console tuần 3 vào repository; không dùng ảnh chỉnh sửa làm minh chứng.
