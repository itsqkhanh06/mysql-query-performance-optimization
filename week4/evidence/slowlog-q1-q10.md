# Q1–Q10 trong slow query log ngày 01/01/2027

[Ảnh CloudWatch Logs](slowlog-events-2027-01-01.jpg) · [Ảnh SSM](slowlog-detail-2027-01-01.jpg) · [Ảnh dừng tài nguyên](slowlog-stop-2027-01-01.jpg)

AWS Learner Lab 637423272984, us-east-1. SSM `fbd0a3aa-ef0d-4fae-989b-9b52c049f044` chạy trên EC2 `i-0dc324b919a49930a`. Lệnh trả Success. Dòng đầu ra sau hai mốc UTC trong ảnh SSM lần lượt ghi slow_query_log bật, long_query_time toàn cục và phiên kiểm tra đều 1 giây, log_output FILE và 1.000.000 dòng.

## Phương pháp

[Script Bash trên EC2](../rds/slowlog-sql.sh) mở 10 kết nối đồng thời tới database-1. Mỗi kết nối chạy một SELECT baseline của [bảng Q1–Q10](../query-inventory.md), dùng IGNORE INDEX để tái hiện kế hoạch trước tối ưu khi các index vẫn tồn tại. Bình luận SQL đánh dấu từng câu. Các truy vấn không đổi ngưỡng log và không dùng SLEEP. Q2 và Q5 cùng lọc category_id=120, Q2 nhóm theo trạng thái cho cả năm, Q5 tổng hợp từ 01/01 đến trước 13/01/2024.

[Lệnh lọc trên CloudShell](../rds/slowlog-filter.sh) lấy các sự kiện trong `/aws/rds/instance/database-1/slowquery`, trích mã, thời gian, số dòng và điều kiện lọc. Cả 10 sự kiện có thời điểm 07:33:50 UTC. Để chạy lại độc lập, đổi tiền tố FIT760R1 trong cả hai script và cập nhật thời điểm bắt đầu lọc.

| Mã | Query_time (giây) | Rows_examined |
|---|---:|---:|
| FIT760R1_Q01 | 3.155056 | 1000005 |
| FIT760R1_Q02 | 3.061619 | 1000000 |
| FIT760R1_Q03 | 2.925789 | 1000001 |
| FIT760R1_Q04 | 3.053761 | 1000005 |
| FIT760R1_Q05 | 2.902243 | 1000000 |
| FIT760R1_Q06 | 2.934921 | 1000010 |
| FIT760R1_Q07 | 3.065632 | 1000001 |
| FIT760R1_Q08 | 3.093009 | 1000005 |
| FIT760R1_Q09 | 2.987185 | 1000001 |
| FIT760R1_Q10 | 2.911637 | 1000000 |

Cả 10 baseline vượt 1 giây dưới tải đồng thời. Bảng trước/sau vẫn dùng median của các lượt chạy tuần tự cùng điều kiện. Số liệu ở đây chỉ dùng để chứng minh luồng ghi log khi nhiều truy vấn cùng chạy.
