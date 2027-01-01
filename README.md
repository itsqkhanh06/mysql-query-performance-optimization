# Tối ưu hiệu năng truy vấn MySQL trên AWS RDS

**[Báo cáo tổng kết](week4/report.md) · [Video demo trên Google Drive](https://drive.google.com/file/d/11pPldArH_2yvWLQnyPxlfQ0tiaG-5c9i/view?usp=drive_link) · [Kiến trúc AWS](week4/architecture.md) · [Minh chứng](week4/evidence/README.md)**

Nhóm tối ưu 10 truy vấn trên 1.000.000 dòng trong Amazon RDS MySQL. Hai chỉ mục bao phủ giúp giảm thời gian thực thi trung vị từ 95,326% đến 99,977%. Cả 10 truy vấn giữ nguyên kết quả. CloudWatch Logs ghi nhận đủ 10 truy vấn khi nhóm chạy đồng thời các câu SQL trước tối ưu.

[Sysbench](week4/evidence/sysbench-million.md) chạy bốn luồng đọc trong 180 giây, đạt 2.569,03 truy vấn/giây với độ trễ p95 là 1,64 ms.

## Tổng hợp công việc bốn tuần

| Nhật ký | Khánh (giờ) | Chiến (giờ) | Cả nhóm (giờ) | Kết quả |
|:---|---:|---:|---:|:---|
| [Tuần 1](week1/worklog.md) | 9,0 | 8,0 | 17,0 | Thiết kế kiến trúc, thiết lập hạ tầng và gắn nhãn |
| [Tuần 2](week2/worklog.md) | 8,5 | 8,3 | 16,8 | Triển khai EC2, RDS, nạp dữ liệu và kiểm tra log |
| [Tuần 3](week3/worklog.md) | 9,5 | 10,0 | 19,5 | Đo Q1, xác nhận TLS và triển khai dashboard |
| [Tuần 4](week4/worklog.md) | 12,3 | 12,0 | 24,3 | Kiểm thử Q1–Q10, thử tải, đối soát chi phí, báo cáo và demo |
| **Tổng** | **39,3** | **38,3** | **77,6** | **Mỗi thành viên đạt ít nhất 8 giờ mỗi tuần** |

## Tuần 1

- [Tổng quan phần việc](week1/README.md)
- [Sơ đồ kiến trúc](week1/architecture.md)
- [Worklog và thời lượng](week1/worklog.md)
- [Ảnh minh chứng AWS](week1/evidence/README.md)

## Tuần 2

- [Tổng quan và hướng dẫn tái lập](week2/README.md)
- [Worklog](week2/worklog.md)
- [Danh mục minh chứng](week2/evidence/README.md)

## Tuần 3

- [Tổng quan, checklist và kết quả xác minh](week3/README.md)
- [Worklog tuần 3](week3/worklog.md)
- [CloudFormation dashboard](week3/cloudformation/README.md)
- [SQL và cấu hình tuần 3](week3/rds/)
- [Minh chứng benchmark, bảo mật và CloudWatch](week3/evidence/README.md)

## Tuần 4

- [Kết quả kiểm thử và bàn giao](week4/README.md)
- [Bảng so sánh 10 truy vấn](week4/query-inventory.md)
- [SQL, Bash và Lua](week4/rds/)
- [Cảnh báo CPU](week4/monitoring/rds-cpu.json)
- [Chi phí bốn tuần](week4/evidence/monitoring-cost.md) · [Trạng thái sau kiểm thử](week4/evidence/slowlog-stop-2027-01-01.jpg)
- [Kịch bản trình diễn](week4/demo-script.md)
