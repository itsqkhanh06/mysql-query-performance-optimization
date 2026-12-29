# Benchmark Q3–Q10 — 29/12/2026

## Môi trường và cách đo

- AWS account: `637423272984`, region: `us-east-1`.
- RDS MySQL `database-1`, database `query_perf`, bảng `bench_records` có 1.000.000 dòng.
- Chạy từ EC2 `i-0dc324b919a49930a` qua SSM Run Command, kết nối MySQL có TLS và kiểm tra chứng thư máy chủ.
- SSM Command ID: `4921e3bf-8ede-4607-8f7d-278752540511`; trạng thái: `Success`.
- Mỗi phía của từng truy vấn chạy `EXPLAIN ANALYZE` năm lần. Baseline dùng `IGNORE INDEX` trên hai index account/category hiện có; lượt tối ưu dùng `FORCE INDEX` trên index tương ứng. Median lấy từ năm thời gian iterator gốc.
- Lượt kiểm tra cuối được ghi lúc `2026-12-29 11:43:57 UTC`. Ảnh CloudShell giữ account ID, region, UTC time và output: [quytchin-q3-q10-benchmark-2026-12-29.png](quytchin-q3-q10-benchmark-2026-12-29.png).
- Ảnh rà lại output CloudShell đã lưu cho Q3–Q6: [quytchin-q3-q6-cloudshell-2026-12-29.png](quytchin-q3-q6-cloudshell-2026-12-29.png). Ảnh này truy xuất kết quả SSM đã hoàn tất, không chạy lại benchmark.
- Ảnh rà lại output CloudShell đã lưu cho Q7–Q10: [quytchin-q7-q10-cloudshell-2026-12-29.png](quytchin-q7-q10-cloudshell-2026-12-29.png). Ảnh này truy xuất kết quả SSM đã hoàn tất, không chạy lại benchmark.

## Kết quả

| Query | Index dùng sau tối ưu | Median trước (ms), 5 mẫu | Median sau (ms), 5 mẫu | EXPLAIN ANALYZE trước → sau | Đối chiếu output |
|---|---|---|---|---|---|
| Q3 | `idx_bench_account_created_status_amount` | 349 (349, 347, 344, 350, 389) | 0,0895 (2,49, 0,107, 0,0888, 0,0852, 0,0895) | Table scan thực tế 1.000.000 → covering index range scan thực tế 1 | `RESULT_MATCH Q3` |
| Q4 | `idx_bench_account_created_status_amount` | 356 (358, 356, 355, 355, 364) | 16,2 (16,1, 16,2, 16,1, 17,4, 16,2) | Table scan 1.000.000 → covering index range scan 20.000 | `RESULT_MATCH Q4` |
| Q5 | `idx_bench_category_created_status_amount` | 277 (278, 277, 275, 277, 278) | 0,538 (0,495, 17,2, 0,538, 0,495, 0,581) | Table scan 1.000.000 → covering index range scan 1.000 | `count=1000`, `sum=496200.00`, hai output khớp |
| Q6 | `idx_bench_category_created_status_amount` | 310 (309, 310, 310, 311, 478) | 5,06 (5,04, 5,17, 5,03, 5,06, 5,06) | Table scan 1.000.000 → covering index range scan 10.000 | Mười nhóm category và aggregate khớp |
| Q7 | `idx_bench_category_created_status_amount` | 345 (343, 345, 349, 343, 347) | 0,38 (0,41, 0,365, 0,38, 0,38, 0,372) | Table scan 1.000.000 → covering index range scan 346 | Các nhóm status và aggregate khớp |
| Q8 | `idx_bench_account_created_status_amount` | 353 (352, 357, 353, 352, 355) | 8,19 (8,22, 8,19, 8,22, 8,06, 7,97) | Table scan 1.000.000 → covering index range scan 10.000 | Năm nhóm status và average khớp |
| Q9 | `idx_bench_category_created_status_amount` | 348 (348, 351, 348, 345, 343) | 0,447 (0,433, 0,447, 0,49, 0,441, 0,471) | Table scan 1.000.000 → covering index range scan 432 | Nhóm status và aggregate khớp |
| Q10 | `idx_bench_account_created_status_amount` | 337 (337, 337, 335, 339, 338) | 4,62 (4,82, 4,5, 7,1, 4,1, 4,62) | Table scan 1.000.000 → covering index range scan 10.000 | `status=2`, count/sum khớp |

Q3–Q10 đều kết thúc với marker `RESULT_MATCH`; script chỉ phát marker này sau khi output baseline bằng output chạy ép index. Toàn bộ lần chạy kết thúc với `ALL_Q3_Q10_COMPLETED`.

## Diễn giải và giới hạn

Tính từ median, mức giảm lần lượt Q3–Q10 là khoảng 99,974%, 95,45%, 99,81%, 98,37%, 99,89%, 97,68%, 99,87% và 98,63%. Q3 và Q5 có một lượt sau tối ưu chậm bất thường; median cùng năm mẫu được giữ nguyên để thể hiện độ dao động, không loại mẫu. Phép đo tuần tự này cho thấy khác biệt về scan/index trên workload đã chọn, không đại diện thông lượng tải đồng thời và không thay thế benchmark sysbench.

Script có thể xem tại [benchmark-q3-q10.sh](../rds/benchmark-q3-q10.sh). Bảng tổng hợp đủ Q1–Q10 tại [query-inventory.md](../query-inventory.md).
