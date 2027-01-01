# Sysbench trên query_perf.bench_records

Ngày 01/01/2027, tài khoản 637423272984, us-east-1. EC2 i-0dc324b919a49930a gửi truy vấn qua TLS tới RDS database-1. SSM Run Command `6e7cb95f-8148-4d22-b778-103143826259` trả về Success.

## Cách chạy lại

Đặt [Lua](../rds/read-million.lua) và [script chạy](../rds/run-million.sh) cạnh nhau trên EC2 đã cài Sysbench 1.1.0, có cấu hình MySQL và CA như phiên trước. Chạy `bash run-million.sh` từ thư mục chứa script. Lượt thực tế dùng SSM ghi cùng nội dung Lua vào thư mục tạm.

Script kiểm tra COUNT(*) bằng 1.000.000 trước khi chạy. Mỗi sự kiện chọn ngẫu nhiên một category_id từ 1 đến 999 và thực hiện một SELECT tính COUNT và SUM(amount). Không tạo bảng mới. Một truy vấn chỉ đọc nhóm được chọn. Kịch bản khác [oltp_read_only 60 giây](sysbench-throughput-attempt-2027-01-01.md), nên không dùng tỷ lệ TPS giữa hai lần để tính mức cải thiện index.

## Trích kết quả SSM

```text
Success 2027-01-01T07:08:41.280Z 2027-01-01T07:11:42.280Z rows=1000000
sysbench 1.1.0
Number of threads: 4
read: 462431
write: 0
other: 0
transactions: 462431 (2569.03 per sec.)
queries: 462431 (2569.03 per sec.)
ignored errors: 0 (0.00 per sec.)
reconnects: 0 (0.00 per sec.)
time elapsed: 180.0025s
Latency (ms):
min: 0.53
avg: 1.56
max: 289.48
95th percentile: 1.64
```

## Đối chiếu CloudWatch

Hai phút trọn vẹn trong cửa sổ SSM cho kết quả CPUUtilization trung bình của database-1 lần lượt là 57,14% lúc 07:09 UTC và 99,35% lúc 07:10 UTC. CPU gần bão hòa trong một phút, cần cân nhắc khi tăng tải. Một phút vượt ngưỡng chưa đủ để [alarm](monitoring-cost.md) chuyển sang ALARM. Kết quả chỉ mô tả bốn luồng đọc trong ba phút.

## Dừng tài nguyên

EC2 waiter hoàn tất trước khi CloudShell ghi `RDS-stopped-2027-01-01T07:16:44Z`. Lệnh describe-db-instances trả `stopped db.t3.micro False 0`.
