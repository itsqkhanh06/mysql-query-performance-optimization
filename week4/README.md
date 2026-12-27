# Tuần 4 — Hoàn thiện sản phẩm

Tuần này nhóm kiểm thử lại sản phẩm trên AWS, hoàn thiện các phép đo truy vấn, rà chi phí và dọn tài nguyên. Sau đó nhóm chốt báo cáo, sơ đồ, minh chứng và video demo tối đa 10 phút.

## Tiến độ đến ngày 27/12/2026

Nhóm đã mở lại môi trường AWS Academy ở `us-east-1`, xác nhận RDS MySQL hoạt động, kết nối từ EC2 qua Session Manager và kiểm tra bảng `query_perf.bench_records` có 1.000.000 dòng. Tài khoản và dữ liệu đăng nhập không được ghi vào tài liệu.

Với truy vấn lọc `category_id=120` trong năm 2024 và nhóm theo `status`, lần đo baseline mới dùng `IGNORE INDEX` để buộc table scan 1.000.000 dòng, khoảng 355 ms. Khi chạy lại với index `(category_id, created_at, status, amount)`, truy vấn dùng covering index range scan, đọc 1.000 dòng và mất khoảng 0,90 ms. Đây là một lần đo ở mỗi trạng thái, cần lặp lại và xác nhận output trước khi chốt số liệu cuối. Ảnh: [trước index](evidence/quytchin-q2-before-index-2026-12-27.png), [sau index](evidence/quytchin-q2-after-index-2026-12-27.png).

Sau khi kiểm tra, nhóm gửi lệnh dừng RDS và EC2. AWS CLI trả trạng thái `stopping` cho cả hai; chưa xác nhận được trạng thái cuối `stopped` trong lần chạy lại này. Chi tiết benchmark và ảnh được lưu tại [minh chứng kiểm tra AWS ngày 27/12](evidence/day1-aws-query-check.md).

| Hạng mục | Trạng thái hiện tại |
|---|---|
| Kiểm tra RDS, EC2 và dữ liệu | Đã xác nhận trong phiên AWS ngày 27/12 |
| Truy vấn category/date | Đã đo trước/sau và thêm index; cần lặp lại phép đo để lấy số liệu ổn định |
| Tổng số truy vấn có kết quả trước/sau | 2/10, tính cả truy vấn tuần 3; còn thiếu 8 truy vấn |
| CloudWatch, TLS, security group và tags | Có minh chứng tuần 3; chưa kiểm tra lại toàn bộ luồng end-to-end trong tuần 4 |
| Sysbench hoặc workload tương đương | Chưa chạy lại trong phiên tuần 4 |
| Chi phí cuối kỳ và dọn tài nguyên | Đã gửi lệnh dừng sau benchmark, trạng thái CLI mới nhất là `stopping`; chưa chốt chi phí cuối kỳ |
| Báo cáo, sơ đồ và video demo | Chưa hoàn tất |
| Worklog theo giờ thực tế | Chưa nhập giờ; không ước lượng thay cho thành viên |

Chi tiết từng truy vấn và số đo hiện có nằm tại [query-inventory.md](query-inventory.md).

## Checklist tuần 4

| Hạng mục | Điều kiện hoàn tất | Bằng chứng cần có | Trạng thái |
|---|---|---|---|
| Kiểm thử đầu-cuối | EC2 kết nối RDS bằng TLS; chạy workload; slow query tới CloudWatch; dashboard hiển thị log/metric; security group đúng thiết kế | Transcript CLI/SSM và ảnh AWS Console/CloudShell đã cắt thanh địa chỉ, giữ nguyên nội dung AWS | Chưa hoàn tất trong tuần 4 |
| Tối ưu truy vấn | Ít nhất 10 truy vấn được phân tích/tối ưu; có EXPLAIN và phép đo trước/sau; xác minh output | SQL, transcript benchmark và bảng tổng hợp | Có 2/10 truy vấn; còn thiếu 8 |
| Dữ liệu và workload | Xác nhận ít nhất 1.000.000 dòng; mô tả workload; thử sysbench hoặc ghi rõ giới hạn và phương án thay thế | Row count, lệnh/kịch bản và output | Đã xác nhận 1.000.000 dòng ngày 27/12; workload chưa chạy lại |
| Bảo mật và monitoring | Kiểm tra TLS, SG, slow log, CloudWatch log event/dashboard; Enhanced Monitoring tắt; nêu rõ PI nếu không khả dụng | Cấu hình và ảnh/log tương ứng | Có minh chứng tuần 3; chưa kiểm tra lại end-to-end tuần 4 |
| Chi phí và dọn tài nguyên | Ghi cấu hình, xem chi phí khả dụng, dừng/xóa tài nguyên sau khi lấy bằng chứng | CLI/Console và ghi chú chi phí | RDS và EC2 đã `stopped`; chưa chốt chi phí cuối kỳ |
| Báo cáo, sơ đồ, demo | Báo cáo hoàn thiện theo cấu trúc tuần 1/2; sơ đồ khớp triển khai; demo không quá 10 phút | Report, sơ đồ, video | Chưa làm trong tuần 4 |
| Worklog | Mỗi thành viên có ít nhất 8 giờ; ghi ngày, người, công việc, kết quả và giờ thực tế | Worklog tuần 4 | Chưa ghi giờ thực tế |

## Lịch làm việc đã chốt

| Ngày | Khánh (24110247) | Chiến (24110171) | Đầu ra chung |
|---|---|---|---|
| 27/12 | Rà IaC, tags, network và giới hạn Learner Lab | Kiểm tra schema, row count, workload, danh sách truy vấn và khoảng trống | Kiểm kê ban đầu; không tự ghi giờ worklog nếu chưa có số giờ thực tế |
| 28/12 | Kiểm tra EC2/RDS, TLS, security group và log path | Chạy baseline workload, xác nhận dữ liệu và thử sysbench | Baseline, trạng thái môi trường và giới hạn |
| 29/12 | Kiểm tra log group, metric/dashboard và quyền truy cập | Đo trước/sau cho truy vấn, kiểm tra output | Bảng benchmark và evidence |
| 30/12 | Phối hợp chạy kiểm thử tích hợp AWS, xử lý cấu hình | Chạy lại workload, đối chiếu slow log/EXPLAIN | Bằng chứng E2E và lỗi đã xử lý |
| 31/12 | Rà chi phí và tài nguyên, thu bằng chứng trước cleanup | Hoàn thiện nội dung kỹ thuật và kịch bản demo | Chi phí/trạng thái dọn dẹp và video ≤10 phút |
| 01/01 | Rà IaC, sơ đồ, README và Git | Rà báo cáo, worklog, kết quả và video | Gói bàn giao cuối, mỗi commit/push theo đúng tài khoản người phụ trách |

Lịch dự kiến khoảng 1,5 giờ/người/ngày trong sáu ngày, xấp xỉ 9 giờ/người. Worklog phải phản ánh giờ thực tế, tối thiểu 8 giờ mỗi người.

## Bằng chứng

- Lưu ảnh Console/CloudShell rõ nét, mỗi ảnh chứng minh một kết quả. Cắt thanh địa chỉ/link web và vùng ChatGPT debug, giữ nguyên nội dung AWS cùng các thông tin rubric cần thấy.
- Không ghép ảnh, sửa chữ/số hoặc che trạng thái AWS. Nếu cần account ID, region, thời gian thì giữ trong vùng AWS hoặc bổ sung transcript CLI.
- Mỗi ảnh/transcript phải được liên kết từ báo cáo hoặc danh mục evidence và mô tả cụ thể điều nó xác minh.
- Phân biệt kết quả cũ với kết quả tuần 4; không dùng ảnh ngày 25/12 để khẳng định trạng thái ngày 27/12.

## Ghi nhận công cụ hỗ trợ

Nhóm có sử dụng công cụ AI để tham khảo, rà soát nội dung và hỗ trợ xử lý lỗi. Các cấu hình, lệnh chạy và kết quả trong báo cáo cần được thành viên kiểm tra lại và giải thích được khi bảo vệ.
