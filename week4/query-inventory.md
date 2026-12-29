# Kiểm kê benchmark truy vấn tuần 4

## Cách ghi nhận

Mỗi dòng được tính là đã benchmark khi có truy vấn xác định, kế hoạch thực thi trước và sau, phép đo trên cùng dữ liệu và xác nhận kết quả đầu ra. Q1 có median từ 5 lần đo ở tuần 3. Q2 được đo 5 lần mỗi phía ngày 29/12/2026. Các truy vấn còn lại chưa có số liệu.

## Kết quả

| Mã | Truy vấn | Trước tối ưu | Sau tối ưu | Kết luận |
|---|---|---|---|---|
| Q1 | Lọc theo `account_id`, khoảng `created_at`, nhóm theo `status` | Tuần 3: table scan khoảng 1.000.000 dòng, median 357 ms trong 5 lần đo | Covering index `idx_bench_account_created_status_amount`, median 16,2 ms trong 5 lần đo | Đã đo lặp lại, giảm 95,46%, khoảng 22,04 lần nhanh hơn |
| Q2 | `category_id=120`, ngày trong năm 2024, nhóm theo `status` | Ngày 29/12: 5 lần `EXPLAIN ANALYZE`, table scan 1.000.000 dòng; median tổng thời gian 371 ms | Ngày 29/12: 5 lần `EXPLAIN ANALYZE`, covering index range scan 1.000 dòng; median tổng thời gian 0,915 ms | Hai SELECT có và không dùng index trả cùng kết quả (`status=0`, `SUM(amount)=496200.00`). Median giảm 99,75%, khoảng 405,5 lần nhanh hơn |
| Q3–Q10 | Chưa chạy | — | — | Còn 8 truy vấn để đạt tối thiểu 10 |

Q2 dùng index `(category_id, created_at, status, amount)`. Số liệu 5 lần đo và kiểm tra kết quả ngày 29/12 nằm tại [benchmark của Chiến](evidence/quytchin-q2-benchmark-2026-12-29.md), ảnh kết quả ở [CloudShell](evidence/quytchin-q2-benchmark-2026-12-29.png). Baseline và các lượt mẫu ngày 28/12 được giữ tại [ghi chú baseline của Chiến](evidence/quytchin-baseline-2026-12-28.md).

## Các bước còn lại

1. Chọn thêm tám truy vấn phù hợp với workload và các cột trong bảng `bench_records`.
2. Với từng truy vấn, lưu câu lệnh, `EXPLAIN`/`EXPLAIN ANALYZE`, số dòng đọc, thời gian và kiểm tra kết quả trước/sau.
3. Lặp cùng cách đo để tính median. Giữ nguyên dữ liệu, cấu hình và điều kiện lọc khi so sánh.
4. Chỉ thêm index khi kế hoạch thực thi cho thấy phù hợp. Kiểm tra index trùng lặp và ghi nhận chi phí lưu trữ cũng như ảnh hưởng tới ghi dữ liệu.
5. Cập nhật trạng thái hoàn thành dựa trên minh chứng đã lưu, không tính kế hoạch dự kiến là kết quả.

Tính đến lần cập nhật này có 2/10 truy vấn với phép đo trước/sau; yêu cầu tối thiểu 10 truy vấn chưa hoàn thành. Chưa có phép đo concurrency/throughput vì `sysbench` không cài sẵn.

