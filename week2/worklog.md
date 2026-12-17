# Worklog tuần 2

**Đồ án:** Tối ưu hiệu năng truy vấn MySQL trên AWS RDS<br>
**Môn:** Cloud Computing — HCMUTE<br>
**Giảng viên:** Huỳnh Xuân Phụng<br>
**Nhóm:** Databases<br>
**Môi trường:** AWS Academy Learner Lab, account `637423272984`, region `us-east-1`.

| Thành viên | Phân công tuần 2 | Kết quả có thể xác nhận hiện tại | Thời gian thực tế |
|---|---|---|---|
| Lê Phạm Quang Khánh (24110247, `itsqkhanh06`) | AWS foundation, RDS/private networking, security group, slow query log/CloudWatch và tích hợp | RDS `database-1` được kiểm tra Available trước khi dừng tạm; private, 20 GiB gp2; DB SG nhận 3306 từ client SG; slow query export được chọn; runtime sau reboot xác nhận `slow_query_log=ON`, ngưỡng 1 giây; counter 0→1 sau probe; Enhanced Monitoring tắt. CloudWatch có hai event probe. RDS đã dừng tạm, Console xác nhận 0 connections | **8,5 giờ** |
| Trần Quyết Chiến (24110171, `QuytChin`) | EC2 client, MySQL client, dữ liệu/workload, benchmark và kiểm tra số dòng | EC2 `i-0dc324b919a49930a` được kiểm tra SSH; MariaDB client 10.5 cài; TCP EC2→RDS:3306 thông; transcript ghi nhận import với `row_count=1000000`. EC2 hiện Stopped | **8,3 giờ** |

## Nhật ký theo đầu việc

| Đầu việc | Phụ trách | Kết quả | Thời gian thực tế |
|---|---|---|---|
| Rà tài liệu tuần 1 và lập checklist tuần 2 | Khánh + Chiến | Checklist tại [README tuần 2](README.md); phân công là phương án nhóm | Khánh 0,4 giờ; Chiến 0,4 giờ |
| Tạo DB subnet group và cấu hình DB SG | Khánh + Chiến | `mysql-query-performance-db-subnets` dùng hai private subnet; DB SG inbound 3306 chỉ từ client SG | Khánh 1,0 giờ; Chiến 0,4 giờ |
| Tạo RDS private và cấu hình slow log/CloudWatch | Khánh + Chiến | `database-1`, MySQL Community 8.4.13 `db.t3.micro`, VPC dự án, Publicly accessible=No, 20 GiB gp2; slow-log ON/1s, counter 0→1 sau probe, hai event CloudWatch; Enhanced Monitoring tắt | Khánh 2,6 giờ; Chiến 0,4 giờ |
| Tạo EC2 benchmark client và SG SSH | Chiến + Khánh | `i-0dc324b919a49930a`, `t3.micro`, AL2023, 8 GiB gp3; SSH SG chỉ nhận ba nguồn `/32` đã duyệt; SSH thành công; `LabInstanceProfile` (role `LabRole`) đã gắn và xác minh tại [evidence 18](evidence/README.md) | Khánh 0,5 giờ; Chiến 2,2 giờ |
| Chuẩn bị dữ liệu và workload/baseline | Chiến + Khánh | MariaDB client, schema/baseline, TCP 3306, import và output baseline; `sysbench` không có trong repo AL2023 mặc định | Khánh 0,5 giờ; Chiến 3,3 giờ |
| Lưu ảnh thật, rà soát và hoàn thiện báo cáo | Khánh + Chiến | Mười một ảnh AWS Console, output row-count, SSH, slow-log diagnostic, tags, trạng thái tài nguyên và tài liệu | Khánh 3,5 giờ; Chiến 1,6 giờ |
