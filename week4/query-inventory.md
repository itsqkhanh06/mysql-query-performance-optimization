# Kết quả tối ưu 10 truy vấn MySQL

[Báo cáo](report.md) · [Video demo trên Google Drive](https://drive.google.com/file/d/11pPldArH_2yvWLQnyPxlfQ0tiaG-5c9i/view?usp=drive_link) · [Minh chứng](evidence/README.md)

[CloudWatch ghi đủ Q1–Q10](evidence/slowlog-q1-q10.md) khi chạy đồng thời 10 baseline. Các median dưới đây được đo tuần tự.

## Cách ghi nhận

Một truy vấn được tính khi có câu SQL, kế hoạch thực thi trước/sau, năm lượt đo mỗi phía trên cùng dữ liệu và xác nhận output giống nhau. Q1 được đo trong tuần 3, Q2 ngày 29/12 và Q3–Q10 ngày 30/12/2026. Phần lớn truy vấn dùng hai covering index hiện có; baseline loại trừ hai index bằng `IGNORE INDEX`, lượt tối ưu ép index phù hợp bằng `FORCE INDEX`.

Thời gian trong bảng là median thời gian iterator gốc do `EXPLAIN ANALYZE` ghi nhận. Số dòng là số dòng thực tế ở scan iterator; trước tối ưu đều đọc khoảng 1.000.000 dòng. Mức cải thiện tính từ median, không phải thời gian tải đồng thời.

## Bảng trước/sau

| Mã | Truy vấn | Phương pháp tối ưu | EXPLAIN trước → sau | Median trước → sau | Mức cải thiện | Kiểm tra tính đúng |
|---|---|---|---|---|---|---|
| Q1 | Lọc `account_id` và khoảng `created_at`, nhóm theo `status` | Index `idx_bench_account_created_status_amount` | Table scan ~1.000.000 dòng → covering index range scan 20.001 dòng | 357 ms → 16,2 ms, 5 lần mỗi phía | Giảm 95,46%, nhanh hơn 22,04 lần | Năm nhóm `status`, `count` và `SUM(amount)` trùng nhau; [transcript tuần 3](../week3/evidence/query-benchmark.txt) |
| Q2 | Lọc `category_id=120` trong năm 2024, nhóm theo `status` | Index `idx_bench_category_created_status_amount`; `IGNORE INDEX` so với `FORCE INDEX` | Table scan ~1.000.000 dòng → covering index range scan 1.000 dòng | 371 ms → 0,915 ms, 5 lần mỗi phía | Giảm 99,75%, nhanh hơn 405,5 lần | Cùng output `status=0`, `SUM(amount)=496200.00`; [benchmark Q2](evidence/quytchin-q2-benchmark-2026-12-29.md) |
| Q3 | `account_id=120000`, ngày 1–13/1, nhóm status, count và sum | `idx_bench_account_created_status_amount` | Table scan 1.000.000 → covering index range scan 1 dòng | 350 ms → 0,0809 ms, 5 lần mỗi phía | Giảm 99,977%, nhanh hơn 4.326 lần | Output baseline và index trùng, `RESULT_MATCH Q3` |
| Q4 | `account_id` 210000–229999, ngày 1–13/1, nhóm status, count và sum | `idx_bench_account_created_status_amount` | Table scan 1.000.000 → covering index range scan 20.000 dòng | 353 ms → 16,5 ms, 5 lần mỗi phía | Giảm 95,326%, nhanh hơn 21,39 lần | Năm nhóm status và count/sum trùng, `RESULT_MATCH Q4` |
| Q5 | `category_id=120`, ngày 1–13/1, count và sum | `idx_bench_category_created_status_amount` | Table scan 1.000.000 → covering index range scan 1.000 dòng | 278 ms → 0,510 ms, 5 lần mỗi phía | Giảm 99,817%, nhanh hơn 545,1 lần | `count=1000`, `sum=496200.00` ở cả hai cách chạy, `RESULT_MATCH Q5` |
| Q6 | `category_id` 110–119, ngày 1–13/1, nhóm theo category, count và sum | `idx_bench_category_created_status_amount` | Table scan 1.000.000 → covering index range scan 10.000 dòng | 304 ms → 5,13 ms, 5 lần mỗi phía | Giảm 98,313%, nhanh hơn 59,26 lần | Mười nhóm category, count/sum trùng, `RESULT_MATCH Q6` |
| Q7 | `category_id=100`, ngày 1–5/1, nhóm status, count và sum | `idx_bench_category_created_status_amount` | Table scan 1.000.000 → covering index range scan 346 dòng | 340 ms → 0,361 ms, 5 lần mỗi phía | Giảm 99,894%, nhanh hơn 941,8 lần | Nhóm status, count/sum trùng, `RESULT_MATCH Q7` |
| Q8 | `account_id` 400000–409999, ngày 1–13/1, nhóm status, count và average | `idx_bench_account_created_status_amount` | Table scan 1.000.000 → covering index range scan 10.000 dòng | 360 ms → 7,97 ms, 5 lần mỗi phía | Giảm 97,786%, nhanh hơn 45,17 lần | Năm nhóm status, count/average trùng, `RESULT_MATCH Q8` |
| Q9 | `category_id=999`, ngày 5–10/1, nhóm status, count và sum | `idx_bench_category_created_status_amount` | Table scan 1.000.000 → covering index range scan 432 dòng | 343 ms → 0,434 ms, 5 lần mỗi phía | Giảm 99,873%, nhanh hơn 790,3 lần | Nhóm status, count/sum trùng, `RESULT_MATCH Q9` |
| Q10 | `account_id` 500000–509999, `status=2`, ngày 1–13/1, count và sum | `idx_bench_account_created_status_amount` | Table scan 1.000.000 → covering index range scan 10.000 dòng | 507 ms → 4,05 ms, 5 lần mỗi phía | Giảm 99,201%, nhanh hơn 125,2 lần | `status=2`, count/sum trùng, `RESULT_MATCH Q10` |

## Minh chứng Q3–Q10

Q3–Q10 chạy qua SSM Run Command từ EC2 đến RDS, dùng kết nối TLS và cùng bảng `query_perf.bench_records` có 1.000.000 dòng. Mỗi câu chạy năm lần mỗi phía. Bảng trên dùng lượt chạy mới nhất ngày 30/12; transcript lưu các mẫu, median, dòng scan của `EXPLAIN ANALYZE` và output đối chiếu tại [minh chứng benchmark Q3–Q10 ngày 30/12](evidence/quytchin-q3-q10-benchmark-2026-12-30.md). Lượt chạy ngày 29/12 được lưu riêng tại [transcript ngày 29/12](evidence/quytchin-q3-q10-benchmark-2026-12-29.md). Ảnh CloudShell tổng thể ngày 29/12 tại [ảnh benchmark](evidence/quytchin-q3-q10-benchmark-2026-12-29.png); script tái chạy nằm ở [benchmark-q3-q10.sh](rds/benchmark-q3-q10.sh).

Q2 có transcript tại [benchmark Q2](evidence/quytchin-q2-benchmark-2026-12-29.md) và [ảnh CloudShell Q2](evidence/quytchin-q2-benchmark-2026-12-29.png). Q1 có [transcript tuần 3](../week3/evidence/query-benchmark.txt).

## Kết luận

Đã có kết quả trước/sau cho **10/10 truy vấn**: Q1–Q2 có minh chứng từ các lượt trước, Q3–Q10 có năm mẫu mỗi phía ở lượt chạy ngày 30/12/2026 và output baseline/index khớp. Bảng trên ghi các phép đo tuần tự. [Sysbench 180 giây](evidence/sysbench-million.md) đo riêng tải đồng thời trên cùng bảng một triệu dòng.
