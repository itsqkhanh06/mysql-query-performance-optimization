# Worklog tuần 3

**Đồ án:** Tối ưu hiệu năng truy vấn MySQL trên AWS RDS  
**Môn:** Cloud Computing — HCMUTE  
**Giảng viên:** Huỳnh Xuân Phụng  
**Nhóm:** Databases

| Ngày | Thành viên | Công việc thực hiện | Kết quả | Giờ |
|---|---|---|---|---:|
| 20/12/2026 | Lê Phạm Quang Khánh | Đọc yêu cầu tuần 3, rà trạng thái tuần 2, lập checklist tích hợp | Chốt phạm vi gồm benchmark, bảo mật RDS, CloudWatch và IaC, xác định các đầu ra cần lưu | 1,5 |
| 20/12/2026 | Trần Quyết Chiến | Rà workload `query_perf.bench_records`, chọn query và cách so sánh trước/sau | Chốt dùng cùng truy vấn lọc theo account/date và nhóm theo status để so sánh công bằng | 1,5 |
| 21/12/2026 | Lê Phạm Quang Khánh | Viết và kiểm tra CloudFormation cho CloudWatch dashboard | Template dashboard có metric RDS, slow-query log widget, tham số cấu hình và tags, stack được triển khai thành công | 2,0 |
| 21/12/2026 | Trần Quyết Chiến | Chuẩn bị SQL baseline, tạo index và chạy lại cùng query | Có các bước SQL trước/sau và index `idx_bench_account_created_status_amount` để tái lập phép đo | 2,0 |
| 22/12/2026 | Lê Phạm Quang Khánh | Tích hợp metric RDS và slow-query log vào dashboard | Dashboard hiển thị CPU/connection, read/write latency và truy vấn slow log | 1,5 |
| 22/12/2026 | Trần Quyết Chiến | Rà tính đúng của query, index và dữ liệu đầu vào | Xác nhận workload trên bảng `bench_records` có 1.000.000 dòng, giữ nguyên điều kiện query cho phép đo trước/sau | 1,5 |
| 23/12/2026 | Lê Phạm Quang Khánh | Rà TLS, slow-log settings và giới hạn truy cập RDS | Xác minh TLS, slow log bật với ngưỡng 1 giây và DB SG chỉ nhận TCP 3306 từ client SG | 1,5 |
| 23/12/2026 | Trần Quyết Chiến | Chạy và lưu năm kết quả EXPLAIN trước index | Ghi nhận median trước tối ưu 357 ms, plan dùng table scan trên 1.000.000 dòng | 2,0 |
| 24/12/2026 | Lê Phạm Quang Khánh | Kiểm tra CloudWatch event/dashboard, chuẩn bị ảnh minh chứng | Xác minh log group slow query và dashboard, sắp xếp ảnh AWS cùng transcript vào evidence | 1,5 |
| 24/12/2026 | Trần Quyết Chiến | Chạy năm kết quả sau index, đối chiếu kết quả query | Ghi nhận median sau tối ưu 16,2 ms, covering index range scan, output nhóm status khớp trước/sau | 1,5 |
| 25/12/2026 | Lê Phạm Quang Khánh | Kiểm tra trạng thái tài nguyên, hoàn thiện IaC/evidence | CloudFormation `CREATE_COMPLETE`, CloudWatch nhận slow-query probe mới, EC2 và RDS được xác nhận `stopped` sau kiểm tra | 1,5 |
| 25/12/2026 | Trần Quyết Chiến | Tổng hợp số liệu benchmark và evidence SQL | Hoàn thiện transcript: giảm median 95,46% (khoảng 22,04 lần), lưu kết quả EXPLAIN và phép kiểm tra output | 1,5 |
| **Tổng** | **Lê Phạm Quang Khánh (`itsqkhanh06`)** |  |  | **9,5** |
| **Tổng** | **Trần Quyết Chiến (`QuytChin`)** |  |  | **10,0** |


