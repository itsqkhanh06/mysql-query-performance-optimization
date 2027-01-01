# Trình diễn tối ưu truy vấn trên AWS Learner Lab

**[Video demo trên Google Drive](https://drive.google.com/file/d/11pPldArH_2yvWLQnyPxlfQ0tiaG-5c9i/view?usp=drive_link)**

## Kịch bản và kết quả đối chiếu

| Nội dung | Thao tác trên AWS | Kết quả tham chiếu |
|:---|:---|:---|
| Hạ tầng | Mở RDS, kiểm tra database-1 và nhóm bảo mật | [RDS riêng, TCP 3306 từ EC2](architecture.md) |
| Dữ liệu | Trên EC2 kiểm tra số dòng, TLS và chỉ mục | [Một triệu dòng](evidence/aws-verification-2027-01-01.md) |
| Tối ưu | So sánh EXPLAIN ANALYZE trước và sau dùng chỉ mục, đối chiếu SELECT | [Kết quả 10 truy vấn](query-inventory.md) |
| Tải đọc | Xem số luồng, thông lượng, p95 và lỗi | [Sysbench](evidence/sysbench-million.md) |
| Giám sát | Tìm các mã truy vấn trong CloudWatch Logs, kiểm tra CPU và điều kiện cảnh báo | [Log](evidence/slowlog-q1-q10.md) · [Alarm](monitoring/rds-cpu.json) |
| Kết thúc | Kiểm tra chi phí và trạng thái EC2, RDS | [Chi phí](evidence/monitoring-cost.md) · [Ảnh sau kiểm thử](evidence/slowlog-stop-2027-01-01.jpg) |

[Báo cáo](report.md) · [Worklog](worklog.md)
