# Worklog tuần 2

**Đồ án:** Tối ưu hiệu năng truy vấn MySQL trên AWS RDS<br>
**Môn:** Cloud Computing — HCMUTE<br>
**Giảng viên:** Huỳnh Xuân Phụng<br>
**Nhóm:** Databases<br>
**Môi trường:** AWS Academy Learner Lab, account `637423272984`, region `us-east-1`.

Tổng thời lượng thực tế dưới đây do người dùng xác nhận. Thời gian Codex chuẩn bị tài liệu/script không tính là giờ sinh viên. Không có bảng phân bổ thời gian chi tiết theo từng đầu việc, nên không tự chia nhỏ số giờ tổng.

| Thành viên | Phân công tuần 2 | Kết quả có thể xác nhận hiện tại | Thời gian thực tế |
|---|---|---|---|
| Lê Phạm Quang Khánh (24110247, `itsqkhanh06`) | AWS foundation, RDS/private networking, security group, slow query log/CloudWatch và tích hợp | RDS `database-1` được kiểm tra Available trước khi dừng tạm; private, 20 GiB gp2; DB SG nhận 3306 từ client SG; slow query export được chọn; runtime sau reboot xác nhận `slow_query_log=ON`, ngưỡng 1 giây; counter 0→1 sau probe; Enhanced Monitoring tắt. CloudWatch có hai event probe. RDS đã dừng tạm, Console xác nhận 0 connections | **8,5 giờ** |
| Trần Quyết Chiến (24110171, `QuytChin`) | EC2 client, MySQL client, dữ liệu/workload, benchmark và kiểm tra số dòng | EC2 `i-0dc324b919a49930a` được kiểm tra SSH; MariaDB client 10.5 cài; TCP EC2→RDS:3306 thông; transcript ghi nhận import với `row_count=1000000`. EC2 hiện Stopped | **8,3 giờ** |

## Nhật ký theo đầu việc

| Đầu việc | Phụ trách | Kết quả | Thời gian thực tế |
|---|---|---|---|
| Rà tài liệu tuần 1 và lập checklist tuần 2 | Khánh + Chiến | Checklist tại [README tuần 2](README.md); phân công là phương án nhóm | Không phân bổ riêng |
| Tạo DB subnet group và cấu hình DB SG | Khánh | `mysql-query-performance-db-subnets` dùng hai private subnet; DB SG inbound 3306 chỉ từ client SG | Không phân bổ riêng |
| Tạo RDS private | Khánh | `database-1`, MySQL Community 8.4.13 `db.t3.micro`, VPC dự án, Publicly accessible=No, 20 GiB gp2, autoscaling tắt | Không phân bổ riêng |
| Tạo EC2 benchmark client và SG SSH | Chiến + Khánh | `i-0dc324b919a49930a`, `t3.micro`, AL2023, 8 GiB gp3; SSH SG `sg-0f66d8ebab0c2c4bb` chỉ cho TCP 22 từ ba IP `/32` đã được duyệt; SSH sau khi lab khởi động lại thành công từ runner | Không phân bổ riêng |
| Chuẩn bị dữ liệu và workload/baseline | Chiến | MariaDB 10.5 client cài trên EC2; schema/baseline và CA bundle đã chuyển; TCP 3306 thông; output import xác nhận `row_count=1000000`; `sysbench` không có trong repo AL2023 mặc định | Không phân bổ riêng |
| Lưu ảnh thật, rà soát và hoàn thiện báo cáo | Khánh + Chiến | Mười một ảnh AWS Console, output row-count, SSH, slow-log diagnostic, tags và trạng thái tài nguyên đã lưu | Không phân bổ riêng |
