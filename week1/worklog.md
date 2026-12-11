# NHẬT KÝ CÔNG VIỆC TUẦN 1 (WORKLOG)

## ĐỒ ÁN ĐIỆN TOÁN ĐÁM MÂY
## TỐI ƯU HIỆU NĂNG TRUY VẤN MYSQL TRÊN AWS RDS

**Giảng viên hướng dẫn:** Huỳnh Xuân Phụng
**Nhóm:** Databases
**Môi trường:** AWS Academy Learner Lab — Region `us-east-1`
**Giai đoạn:** Tuần 1 — Tìm hiểu dịch vụ, thiết kế kiến trúc và thiết lập nền tảng

| Mã số sinh viên | Họ và tên | Vai trò |
|---|---|---|
| 24110247 | Lê Phạm Quang Khánh | Kiến trúc và nền tảng AWS |
| 24110171 | Trần Quyết Chiến | Nghiên cứu dịch vụ, rà soát cấu hình và minh chứng |

**Trạng thái tuần 1:** Hoàn thành các yêu cầu của tuần 1. Tỷ lệ hoàn thành này chỉ tính phạm vi tuần 1.

## 1. NHẬT KÝ CÔNG VIỆC — LÊ PHẠM QUANG KHÁNH (24110247)

**Khối lượng:** 7 đầu việc — **9 giờ**.

| STT | Công việc | Thời lượng | Nội dung đã thực hiện | Kết quả / sản phẩm | Trạng thái |
|---:|---|---:|---|---|---|
| 1 | Rà yêu cầu và dịch vụ AWS | 1 giờ | Rà phạm vi tuần 1 và xác định vai trò của RDS MySQL, EC2, CloudWatch Logs, VPC, IAM LabRole và S3 trong đề tài. | Danh sách dịch vụ và yêu cầu nền tảng tuần 1. | Hoàn thành |
| 2 | Thiết kế kiến trúc mạng | 1,5 giờ | Lên phương án VPC `10.40.0.0/16`, bốn subnet trên hai Availability Zone, phân chia public/private và luồng mạng dự kiến. | [Sơ đồ kiến trúc tuần 1](architecture.md). | Hoàn thành |
| 3 | Tạo VPC và subnet | 2 giờ | Tạo VPC, bật DNS support và DNS hostnames, tạo hai public subnet và hai private subnet trên hai Availability Zone. | [VPC](evidence/01-vpc.png) · [Subnets](evidence/02-subnets.png). | Hoàn thành |
| 4 | Cấu hình Internet Gateway, routes và security groups | 1,5 giờ | Gắn Internet Gateway, cấu hình public route qua IGW, private route nội bộ và security groups cho luồng kết nối dự kiến. | [Route tables](evidence/03-route-tables.png) · [Internet Gateway](evidence/04-internet-gateway.png) · [Security groups](evidence/05-security-groups.png). | Hoàn thành |
| 5 | Thiết lập bucket S3 | 1 giờ | Tạo bucket riêng cho minh chứng, bật Block Public Access và mã hóa mặc định AES256. | [Bucket S3](evidence/07-s3-bucket.png) · [Cấu hình và tags](evidence/08-s3-properties-tags.png) · [Block Public Access](evidence/09-s3-public-access.png). | Hoàn thành |
| 6 | Gắn và kiểm tra tags | 1 giờ | Gắn tags `Project` và `Owner`, dùng AWS CLI/Tagging API để rà kết quả. | Tagging API xác nhận 11 tài nguyên có đủ hai tag. | Hoàn thành |
| 7 | Hoàn thiện sơ đồ và tập hợp minh chứng | 1 giờ | Đối chiếu sơ đồ với cấu hình đã triển khai, sắp xếp ảnh theo từng hạng mục tuần 1. | [Danh mục minh chứng](evidence/README.md). | Hoàn thành |
| **Tổng** | **7/7 đầu việc** | **9 giờ** | Hoàn thành phần kiến trúc và thiết lập nền tảng AWS được phân công. | Sơ đồ và ảnh minh chứng tuần 1. | **100%** |

## 2. NHẬT KÝ CÔNG VIỆC — TRẦN QUYẾT CHIẾN (24110171)

**Khối lượng:** 7 đầu việc — **8 giờ**.

| STT | Công việc | Thời lượng | Nội dung đã thực hiện | Kết quả / sản phẩm | Trạng thái |
|---:|---|---:|---|---|---|
| 1 | Tìm hiểu dịch vụ trong yêu cầu đề tài | 1,5 giờ | Tìm hiểu vai trò của RDS MySQL, EC2 và CloudWatch Logs trong kiến trúc đề tài; rà giới hạn AWS Learner Lab liên quan. | Ghi nhận các dịch vụ cần dùng và vai trò của từng dịch vụ trong thiết kế. | Hoàn thành |
| 2 | Rà soát bố trí VPC và subnet | 1,5 giờ | Đối chiếu sơ đồ VPC, hai Availability Zone, hai public subnet, hai private subnet và phương án route. | [Sơ đồ kiến trúc tuần 1](architecture.md). | Hoàn thành |
| 3 | Rà soát security groups | 1 giờ | Kiểm tra quy tắc client security group và nguồn cho phép TCP 3306 trên database security group. | [Ảnh security groups](evidence/05-security-groups.png). | Hoàn thành |
| 4 | Kiểm tra IAM LabRole | 1 giờ | Xác nhận `LabRole` là role có sẵn do Learner Lab cung cấp và ghi nhận trạng thái bằng ảnh. | [Ảnh LabRole](evidence/06-iam-labrole.png). | Hoàn thành |
| 5 | Rà soát cấu hình bucket S3 | 1 giờ | Kiểm tra trạng thái riêng tư, Block Public Access, mã hóa mặc định và tags Project/Owner. | [Ảnh S3 và tags](evidence/07-s3-bucket.png) · [Block Public Access](evidence/09-s3-public-access.png). | Hoàn thành |
| 6 | Đối chiếu kết quả tags | 1 giờ | Hỗ trợ rà kết quả AWS Tagging API và đối chiếu hai tag Project/Owner trên tài nguyên. | Kết quả xác nhận 11 tài nguyên có đủ hai tag. | Hoàn thành |
| 7 | Sắp xếp và rà danh mục ảnh | 1 giờ | Kiểm tra ảnh VPC, subnet, route table, security groups, LabRole và S3; sắp xếp theo danh mục minh chứng. | [Danh mục ảnh AWS tuần 1](evidence/README.md). | Hoàn thành |
| **Tổng** | **7/7 đầu việc** | **8 giờ** | Hoàn thành phần nghiên cứu, rà soát cấu hình và tập hợp minh chứng được phân công. | Danh mục ảnh và kết quả đối chiếu cấu hình. | **100%** |

## 3. TỔNG HỢP KẾT QUẢ TUẦN 1

| Thành viên | Đầu việc | Thời lượng | Mức hoàn thành phần được phân công |
|---|---:|---:|---:|
| Lê Phạm Quang Khánh — 24110247 | 7/7 | 9 giờ | 100% |
| Trần Quyết Chiến — 24110171 | 7/7 | 8 giờ | 100% |
| **Toàn nhóm** | **14/14** | **17 giờ** | **100% yêu cầu tuần 1** |

Tuần 1 đã hoàn thành việc tìm hiểu dịch vụ, thiết kế kiến trúc, vẽ sơ đồ, thiết lập nền tảng VPC/IAM LabRole/S3 và áp dụng tags. Tỷ lệ 100% chỉ phản ánh các yêu cầu của tuần 1, không phải mức hoàn thành toàn bộ đề tài bốn tuần.
