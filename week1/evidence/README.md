# Minh chứng tuần 1

Ảnh được chụp từ AWS Academy Learner Lab tại `us-east-1`. Bộ ảnh ghi lại foundation AWS đã triển khai trong tuần 1.

| STT | Nội dung minh chứng | Kết quả |
|---:|---|---|
| 01 | [VPC](01-vpc.png) | VPC `10.40.0.0/16` đã tạo. |
| 02 | [Subnets](02-subnets.png) | Hai public subnet và hai private subnet trên hai AZ. |
| 03 | [Route tables](03-route-tables.png) | Public route đi qua IGW. Private route table giữ local route. |
| 04 | [Internet Gateway](04-internet-gateway.png) | IGW đã gắn vào VPC. |
| 05 | [Security groups](05-security-groups.png) | Database SG chỉ nhận TCP 3306 từ client SG. |
| 06 | [LabRole](06-iam-labrole.png) | Role `LabRole` có sẵn trong Learner Lab. |
| 07 | [S3 bucket](07-s3-bucket.png) | Bucket lưu trữ minh chứng đã tạo. |
| 08 | [S3 tags](08-s3-properties-tags.png) | Bucket có tags Project và Owner. |
| 09 | [S3 Block Public Access](09-s3-public-access.png) | Block Public Access đang bật. |
| 10 | [AWS context](10-s3-public-access-context.png) | Hiển thị ngữ cảnh AWS Console, region và thời điểm kiểm tra. |

AWS CLI xác nhận 11 tài nguyên có cả hai tags `Project=mysql-query-performance-optimization` và `Owner=student-team`. Cấu hình bucket xác nhận Block Public Access và mã hóa mặc định AES256.
