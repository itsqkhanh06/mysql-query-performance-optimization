# Kiểm kê benchmark truy vấn tuần 4

## Cách ghi nhận

Một truy vấn được tính khi có câu SQL, kế hoạch thực thi trước/sau, năm lượt đo mỗi phía trên cùng dữ liệu và xác nhận output giống nhau. Q1 được đo trong tuần 3, Q2 ngày 29/12 và Q3–Q10 ngày 29/12/2026. Phần lớn truy vấn dùng hai covering index hiện có; baseline loại trừ hai index bằng `IGNORE INDEX`, lượt tối ưu ép index phù hợp bằng `FORCE INDEX`.

Thời gian trong bảng là median thời gian iterator gốc do `EXPLAIN ANALYZE` ghi nhận. Số dòng là số dòng thực tế ở scan iterator; trước tối ưu đều đọc khoảng 1.000.000 dòng. Mức cải thiện tính từ median, không phải thời gian tải đồng thời.

## Bảng trước/sau

| Mã | Truy vấn | Phương pháp tối ưu | EXPLAIN trước → sau | Median trước → sau | Mức cải thiện | Kiểm tra tính đúng |
|---|---|---|---|---|---|---|
| Q1 | Lọc `account_id` và khoảng `created_at`, nhóm theo `status` | Index `idx_bench_account_created_status_amount` | Table scan ~1.000.000 dòng → covering index range scan 20.001 dòng | 357 ms → 16,2 ms, 5 lần mỗi phía | Giảm 95,46%, nhanh hơn 22,04 lần | Năm nhóm `status`, `count` và `SUM(amount)` trùng nhau; [transcript tuần 3](../week3/evidence/query-benchmark.txt) |
| Q2 | Lọc `category_id=120` trong năm 2024, nhóm theo `status` | Index `idx_bench_category_created_status_amount`; `IGNORE INDEX` so với `FORCE INDEX` | Table scan ~1.000.000 dòng → covering index range scan 1.000 dòng | 371 ms → 0,915 ms, 5 lần mỗi phía | Giảm 99,75%, nhanh hơn 405,5 lần | Cùng output `status=0`, `SUM(amount)=496200.00`; [benchmark Q2](evidence/quytchin-q2-benchmark-2026-12-29.md) |
| Q3 | `account_id=120000`, ngày 1–13/1, nhóm status, count và sum | `idx_bench_account_created_status_amount` | Table scan 1.000.000 → covering index range scan 1 dòng | 349 ms → 0,0895 ms, 5 lần mỗi phía | Giảm 99,974%, nhanh hơn 3.899 lần | Output baseline và index trùng, `RESULT_MATCH Q3` |
| Q4 | `account_id` 210000–229999, ngày 1–13/1, nhóm status, count và sum | `idx_bench_account_created_status_amount` | Table scan 1.000.000 → covering index range scan 20.000 dòng | 356 ms → 16,2 ms, 5 lần mỗi phía | Giảm 95,45%, nhanh hơn 21,98 lần | Năm nhóm status và count/sum trùng, `RESULT_MATCH Q4` |
| Q5 | `category_id=120`, ngày 1–13/1, count và sum | `idx_bench_category_created_status_amount` | Table scan 1.000.000 → covering index range scan 1.000 dòng | 277 ms → 0,538 ms, 5 lần mỗi phía | Giảm 99,81%, nhanh hơn 514,9 lần | `count=1000`, `sum=496200.00` ở cả hai cách chạy, `RESULT_MATCH Q5` |
| Q6 | `category_id` 110–119, ngày 1–13/1, nhóm theo category, count và sum | `idx_bench_category_created_status_amount` | Table scan 1.000.000 → covering index range scan 10.000 dòng | 310 ms → 5,06 ms, 5 lần mỗi phía | Giảm 98,37%, nhanh hơn 61,3 lần | Mười nhóm category, count/sum trùng, `RESULT_MATCH Q6` |
| Q7 | `category_id=100`, ngày 1–5/1, nhóm status, count và sum | `idx_bench_category_created_status_amount` | Table scan 1.000.000 → covering index range scan 346 dòng | 345 ms → 0,38 ms, 5 lần mỗi phía | Giảm 99,89%, nhanh hơn 907,9 lần | Nhóm status, count/sum trùng, `RESULT_MATCH Q7` |
| Q8 | `account_id` 400000–409999, ngày 1–13/1, nhóm status, count và average | `idx_bench_account_created_status_amount` | Table scan 1.000.000 → covering index range scan 10.000 dòng | 353 ms → 8,19 ms, 5 lần mỗi phía | Giảm 97,68%, nhanh hơn 43,1 lần | Năm nhóm status, count/average trùng, `RESULT_MATCH Q8` |
| Q9 | `category_id=999`, ngày 5–10/1, nhóm status, count và sum | `idx_bench_category_created_status_amount` | Table scan 1.000.000 → covering index range scan 432 dòng | 348 ms → 0,447 ms, 5 lần mỗi phía | Giảm 99,87%, nhanh hơn 778,5 lần | Nhóm status, count/sum trùng, `RESULT_MATCH Q9` |
| Q10 | `account_id` 500000–509999, `status=2`, ngày 1–13/1, count và sum | `idx_bench_account_created_status_amount` | Table scan 1.000.000 → covering index range scan 10.000 dòng | 337 ms → 4,62 ms, 5 lần mỗi phía | Giảm 98,63%, nhanh hơn 72,9 lần | `status=2`, count/sum trùng, `RESULT_MATCH Q10` |

## Minh chứng Q3–Q10

Q3–Q10 chạy qua SSM Run Command từ EC2 đến RDS, dùng kết nối TLS và cùng bảng `query_perf.bench_records` có 1.000.000 dòng. Mỗi câu chạy năm lần mỗi phía. Transcript lưu các mẫu, median, dòng scan của `EXPLAIN ANALYZE` và output đối chiếu tại [minh chứng benchmark Q3–Q10](evidence/quytchin-q3-q10-benchmark-2026-12-29.md). Ảnh CloudShell tổng thể có account, region, UTC time và kết quả tại [ảnh benchmark](evidence/quytchin-q3-q10-benchmark-2026-12-29.png); ảnh đầu ra được tách nhóm tại [Q3–Q6](evidence/quytchin-q3-q6-cloudshell-2026-12-29.png) và [Q7–Q10](evidence/quytchin-q7-q10-cloudshell-2026-12-29.png). Script tái chạy nằm ở [benchmark-q3-q10.sh](rds/benchmark-q3-q10.sh).

Q2 có transcript tại [benchmark Q2](evidence/quytchin-q2-benchmark-2026-12-29.md) và [ảnh CloudShell Q2](evidence/quytchin-q2-benchmark-2026-12-29.png). Q1 có [transcript tuần 3](../week3/evidence/query-benchmark.txt).

## Kết luận

Đã có kết quả trước/sau cho **10/10 truy vấn**: Q1–Q2 có minh chứng từ các lượt trước, Q3–Q10 hoàn tất ngày 29/12/2026. Cả tám truy vấn mới có năm mẫu mỗi phía và output baseline/index khớp. Đây là phép đo tuần tự trên RDS `db.t3.micro`; chưa phải kiểm thử throughput hoặc concurrency bằng sysbench.
