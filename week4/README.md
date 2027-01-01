# Tuần 4 · Kết quả kiểm thử và bàn giao

**[Báo cáo](report.md) · [Video demo trên Google Drive](https://drive.google.com/file/d/11pPldArH_2yvWLQnyPxlfQ0tiaG-5c9i/view?usp=drive_link) · [Sơ đồ](architecture.md) · [Worklog](worklog.md) · [Minh chứng](evidence/README.md)**

Khánh kiểm tra kết nối EC2 tới RDS, bảo mật, giám sát và chi phí. Chiến đo hiệu năng MySQL, kiểm tra dữ liệu và chạy thử tải. Nhóm hoàn thành báo cáo và video trên AWS Learner Lab tại `us-east-1`.

## Kết quả kiểm thử

| Nội dung | Kết quả | Minh chứng |
|:---|:---|:---|
| Kết nối | EC2 kết nối RDS riêng qua TLS, cổng 3306 chỉ nhận nguồn từ nhóm bảo mật EC2 | [Kiểm tra tích hợp](evidence/khanh-aws-integration-final-2026-12-30.md) |
| SQL | 10/10 kết quả khớp trên bảng 1.000.000 dòng, thời gian trung vị giảm 95,326%–99,977% | [EXPLAIN và thời gian](query-inventory.md) |
| Nhật ký | CloudWatch ghi đủ 10 truy vấn quét bảng chạy đồng thời, ngưỡng 1 giây | [Log Q1–Q10](evidence/slowlog-q1-q10.md) |
| Thử tải | 462.431 lượt đọc trong 180 giây, 4 luồng, 2.569,03 truy vấn/giây, p95 1,64 ms | [Sysbench](evidence/sysbench-million.md) |
| Giám sát | Dashboard và cảnh báo CPU từ 80% trong 3 phút liên tiếp. Một phút đạt 99,35% | [Cấu hình](monitoring/rds-cpu.json) · [Ảnh](evidence/cloudwatch-cpu-alarm-2027-01-01.jpg) |
| Nhãn | Đã kiểm tra Project và Owner trên EC2, RDS, stack, dashboard và nhóm log | [Báo cáo, mục 8.2](report.md) |
| Chi phí | 2,65195 USD trước tín dụng, 0,00 USD sau tín dụng khi làm tròn. Kỳ đối soát chưa có số riêng ngày 01/01 | [Cost Explorer](evidence/monitoring-cost.md) |
| Dừng tài nguyên | EC2 và RDS cùng dừng lúc 07:39:18 UTC ngày 01/01/2027 sau kiểm thử log | [Ảnh AWS](evidence/slowlog-stop-2027-01-01.jpg) |

## Cách đọc số liệu

Nhóm đo từng truy vấn riêng để so sánh hai kế hoạch thực thi, chạy 10 kết nối đồng thời để xác nhận log và dùng Sysbench để đo thông lượng đọc. Ba phép thử có mục đích khác nhau. Performance Insights không khả dụng trên cấu hình lab, Enhanced Monitoring đã tắt.

[Script kiểm thử](rds/) · [Kịch bản demo](demo-script.md) · [Danh mục minh chứng](evidence/README.md)
