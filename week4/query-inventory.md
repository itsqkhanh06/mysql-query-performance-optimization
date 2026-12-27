# Kiểm kê benchmark truy vấn tuần 4

## Cách ghi nhận

Mỗi dòng được tính là đã benchmark khi có truy vấn xác định, kế hoạch thực thi trước và sau, phép đo trên cùng dữ liệu và xác nhận kết quả đầu ra. Thời gian hiện tại dưới đây là số đọc từ một lần chạy `EXPLAIN ANALYZE`, dùng để kiểm tra hướng tối ưu. Cần lặp lại phép đo trước khi chốt báo cáo.

## Kết quả

| Mã | Truy vấn | Trước tối ưu | Sau tối ưu | Kết luận |
|---|---|---|---|---|
| Q1 | Lọc theo `account_id`, khoảng `created_at`, nhóm theo `status` | Tuần 3: table scan khoảng 1.000.000 dòng, median 357 ms trong 5 lần đo | Covering index `idx_bench_account_created_status_amount`, median 16,2 ms trong 5 lần đo | Đã đo lặp lại, giảm 95,46%, khoảng 22,04 lần nhanh hơn |
| Q2 | `category_id=120`, ngày trong năm 2024, nhóm theo `status` | Table scan khoảng 1.000.000 dòng, một lần chạy khoảng 346 ms | Covering index range scan `idx_bench_category_created_status_amount`, 1.000 dòng, một lần chạy khoảng 6,17 ms | Có cải thiện rõ; cần chạy lặp để lấy median |
| Q3–Q10 | Chưa chạy | — | — | Còn 8 truy vấn để đạt tối thiểu 10 |

Q2 dùng index `(category_id, created_at, status, amount)`. Index đã được tạo trên RDS trong phiên AWS ngày 27/12. SQL và nội dung kiểm tra được ghi tại [minh chứng AWS](evidence/day1-aws-query-check.md).

## Các bước còn lại

1. Chọn thêm tám truy vấn phù hợp với workload và các cột trong bảng `bench_records`.
2. Với từng truy vấn, lưu câu lệnh, `EXPLAIN`/`EXPLAIN ANALYZE`, số dòng đọc, thời gian và kiểm tra kết quả trước/sau.
3. Lặp cùng cách đo để tính median. Giữ nguyên dữ liệu, cấu hình và điều kiện lọc khi so sánh.
4. Chỉ thêm index khi kế hoạch thực thi cho thấy phù hợp. Kiểm tra index trùng lặp và ghi nhận chi phí lưu trữ cũng như ảnh hưởng tới ghi dữ liệu.
5. Cập nhật trạng thái hoàn thành dựa trên minh chứng đã lưu, không tính kế hoạch dự kiến là kết quả.

Tính đến lần cập nhật này có 2/10 truy vấn với phép đo trước/sau; yêu cầu tối thiểu 10 truy vấn chưa hoàn thành.
