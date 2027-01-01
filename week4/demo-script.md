# Kịch bản video demo tuần 4 (tối đa 10 phút)

Video cần được quay trực tiếp trên AWS Console/CloudShell và repo. Thời lượng dự kiến khoảng 8 phút. Chỉ trình bày kết quả đang có trong evidence; không diễn lại truy vấn bằng dữ liệu giả.

Khi trình bày CloudWatch, mở [ảnh 10 mã Q01–Q10](evidence/slowlog-events-2027-01-01.jpg). Giải thích ngưỡng 1 giây và tải đồng thời của 10 kết nối.

| Thời gian | Nội dung trình bày | Màn hình / bằng chứng |
|---|---|---|
| 0:00–0:40 | Nêu mục tiêu, hai thành viên và môi trường Learner Lab `us-east-1` | README và kiến trúc |
| 0:40–1:40 | Giải thích EC2 client, RDS private, security group và TLS | AWS Console + `architecture.md` |
| 1:40–2:40 | Xác nhận bảng có một triệu dòng và hai composite index | Transcript benchmark / SQL |
| 2:40–4:50 | Chọn Q5 hoặc một truy vấn đại diện; so sánh table scan, covering index, median và output | `query-inventory.md` và transcript ngày 30/12 |
| 4:50–5:40 | Trình bày workload 4 workers × 5 lượt, giải thích đây là phép thử ngắn | `quytchin-concurrent-load-2026-12-30.md` |
| 5:40–6:50 | Mở CloudWatch dashboard và slow-query event, chỉ ra CPU/kết nối/latency | Dashboard và evidence CloudWatch ngày 30/12 |
| 6:50–7:30 | Rà security và IaC: TLS, DB SG source, monitoring settings, LabRole, dashboard stack | Evidence security và CloudFormation |
| 7:30–8:10 | Trình bày 4 luồng đọc trên một triệu dòng trong 180 giây, 2.569,03 QPS, p95 1,64 ms. Giải thích vì sao một phút CPU 99,35% chưa đủ kích hoạt alarm ba phút. | [Sysbench](evidence/sysbench-million.md), [CloudWatch](evidence/monitoring-cost.md) |
| 8:10–8:40 | Kiểm tra rồi trình bày đúng trạng thái EC2/RDS đang hiển thị tại thời điểm quay | Chỉ nêu `Stopped` hoặc `Stopped temporarily` nếu Console đang hiển thị đúng trạng thái đó; nếu không có DB instance thì nói rõ |

## Trước khi quay

1. Mở lab bằng `Start Lab`, đợi sẵn sàng rồi chọn `AWS`.
2. Kiểm tra đúng account và region, chỉ khởi động tài nguyên cần cho demo.
3. Chuẩn bị sẵn tab CloudWatch, RDS/EC2, repo và các transcript; tránh để credential hoặc thông tin riêng tư lọt vào khung hình.
4. Không sửa đầu ra AWS trong video. Có thể cắt phần chờ tải trang, nhưng không cắt mất ngữ cảnh kết quả.
5. Trước đoạn cleanup, refresh danh sách EC2/RDS và nêu đúng trạng thái hiện thời. Lần kiểm tra ngày 31/12/2026, EC2 `i-0dc324b919a49930a` ở `Stopped`, RDS `database-1` ở `Stopped temporarily`; tham chiếu [ảnh EC2](evidence/aws-2026-12-31-ec2-stopped.jpg) và [ảnh RDS](evidence/aws-2026-12-31-rds-stopped-final.jpg).
6. Video demo được để quay sau; kịch bản này chưa phải video hoàn thành.
