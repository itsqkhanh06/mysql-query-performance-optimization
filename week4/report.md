# Báo cáo tuần 4 — Hoàn thiện sản phẩm

[Sysbench 180 giây](evidence/sysbench-million.md) trên 1.000.000 dòng của `bench_records` đạt 2.569,03 QPS với 4 luồng, p95 1,64 ms, 0 lỗi và 0 reconnect. [CloudWatch](evidence/monitoring-cost.md) ghi nhận CPU trung bình 99,35% trong phút 07:10 UTC. EC2 đã dừng trước khi CLI xác nhận RDS `stopped` lúc **07:16:44 UTC** ngày 01/01/2027. Hai mốc 05:19:02 và 06:57:38 UTC thuộc các phiên trước.

**Đề tài:** Tối ưu hiệu năng truy vấn MySQL trên AWS RDS  
**Môn học:** Cloud Computing — HCMUTE  
**Giảng viên hướng dẫn:** Huỳnh Xuân Phụng  
**Thành viên:** Lê Phạm Quang Khánh (24110247), Trần Quyết Chiến (24110171)  
**Môi trường:** AWS Academy Learner Lab, `us-east-1`

## 1. Tiến độ hoàn thành

Tuần 4 tập trung kiểm thử tích hợp, hoàn thiện phép đo truy vấn, rà soát bảo mật và giám sát, dọn tài nguyên, rồi chuẩn bị báo cáo và demo. Phần kỹ thuật chính đã có bằng chứng: bảng `query_perf.bench_records` có 1.000.000 dòng, đủ 10 truy vấn có kết quả trước/sau, dashboard và slow-query log đã được kiểm tra, kết nối EC2 tới RDS dùng TLS.

| Hạng mục | Kết quả tuần 4 | Trạng thái |
|---|---|---|
| Tích hợp EC2 → RDS | Kết nối từ EC2 qua SSM, TLS hoạt động, truy vấn trả dữ liệu | Đã xác minh |
| Tối ưu và kiểm thử SQL | Q1–Q10 có kết quả trước/sau; Q2–Q10 có năm mẫu mỗi phía; output được đối chiếu | Đã có minh chứng |
| CloudWatch | Dashboard, metric và slow-query event đã được ghi nhận; probe `SELECT SLEEP(3)` xuất hiện lúc 05:13:41 UTC với `Query_time=3.000286`; log group có tags và retention 30 ngày | Đã xác minh end-to-end |
| Bảo mật | RDS private, inbound 3306 giới hạn theo client SG, TLS, Enhanced Monitoring tắt; EC2 dùng profile Learner Lab | Đã xác minh |
| IaC và tags | Dashboard được quản lý bằng CloudFormation; stack và tài nguyên liên quan có tags Project/Owner | Đã xác minh từ lượt rà soát ngày 29/12 |
| Báo cáo, sơ đồ, evidence index, demo script | Nội dung tuần 4 đã hoàn thiện trong repo | Video demo được nhóm quay sau theo kế hoạch |
| Workload và throughput | Q5 chạy 4 workers × 5 lượt; 20 output khớp. Sysbench 1.1.0 chạy `oltp_read_only` 60 giây, 4 threads: 462,17 TPS, 7.394,75 QPS, latency trung bình 8,65 ms, p95 10,46 ms, 0 lỗi/reconnect | Đã đo thêm 180 giây trên bảng chính, đạt 2.569,03 QPS; kết quả benchmark ghi riêng với bảng tối ưu 10 truy vấn |
| Chi phí kỳ tháng 12 | Cost Explorer ghi nhận Usage `$2.6519500061`, Credit `-$2.6519519928`, số ròng `-$0.0000019867` trên cả ba metric. Usage gồm RDS `$1.5060`, CloudWatch `$0.6667`, EC2 Other `$0.3011`, EC2 Compute `$0.1196`, VPC `$0.0581` và các khoản nhỏ khác. Usage/credit giải thích số ròng gần 0; chênh lệch chính xác giữa Usage `$2.65195` và Console Home `$2.40` ở snapshot trước chưa đối chiếu được | Đã đối chiếu Cost Explorer; chênh lệch snapshot chưa rõ |
| Worklog giờ thực tế | Khánh 12,3 giờ; Chiến 12,0 giờ, đều vượt mức tối thiểu 8 giờ | Đã cập nhật theo ngày trong [worklog tuần 4](worklog.md) |
| Video demo | Có kịch bản, chưa có bản ghi video | Chưa hoàn tất |

### Cập nhật kiểm tra ngày 31/12/2026

EC2 `i-0dc324b919a49930a` được phát hiện đang chạy trong phiên Console, sau đó gửi lệnh stop và xác nhận trạng thái `Stopped`. Sau khi trang RDS tải đầy đủ, `database-1` được xác nhận `Stopped temporarily`; ảnh Console được lưu tại [ảnh RDS ngày 31/12](evidence/aws-2026-12-31-rds-stopped-final.jpg). Console Home hiển thị `$2.40` tại thời điểm mở trang. Cost Explorer ngày 01/01 cho kỳ tháng 12 tách rõ Usage `$2.6519500061` và Credit `-$2.6519519928`, nên số ròng là `-$0.0000019867` (xấp xỉ $0 sau credit). Khoản credit giải thích tổng ròng gần 0; phần chênh chính xác giữa Usage `$2.65195` và snapshot Console Home `$2.40` chưa xác định được vì khác thời điểm/cách tổng hợp. Chi tiết tại [xác minh AWS ngày 01/01](evidence/aws-verification-2027-01-01.md). [Đối chiếu chi phí theo ngày](evidence/monitoring-cost.md) cho thấy Usage đến hết 30/12 là 2,4862 USD, riêng 31/12 là 0,1657 USD. Nhóm dùng tổng Usage tháng 12 và credit cùng kỳ để báo cáo.

Theo yêu cầu, video demo được để lại thực hiện sau; kịch bản có sẵn không được tính là video đã hoàn tất.

### Bổ sung kiểm tra AWS ngày 01/01/2027

Trong Learner Lab, EC2 `i-0dc324b919a49930a` dùng `LabInstanceProfile` và SSM báo `Online`. RDS `database-1` là MySQL 8.4.13, lớp `db.t3.micro`, private và `available` trước cleanup. Truy vấn `COUNT(*)` trực tiếp trả đúng `1.000.000` dòng; hai composite index trên `bench_records` hiện diện. Phiên SQL xác nhận TLS `TLS_AES_256_GCM_SHA384`. Enhanced Monitoring vẫn tắt. Với engine/version/class/region hiện tại, API orderable options trả `SupportsPerformanceInsights=False`.

Dashboard và stack CloudFormation vẫn tồn tại. CloudWatch slow-query log group đã được gắn tags `Project` và `Owner`, retention đặt 30 ngày. Lần lọc đầu sau `SELECT SLEEP(2)` trả rỗng; sau đó probe `SELECT SLEEP(3) AS log_probe` chạy thành công qua SSM và CloudWatch ghi event lúc `05:13:41 UTC`, `Query_time=3.000286`. Kết quả này xác nhận slow-query log đến CloudWatch sau độ trễ ingest. Transcript tại [xác minh AWS ngày 01/01](evidence/aws-verification-2027-01-01.md).

Trong phiên kiểm tra đầu tiên, trước các lượt Sysbench, CLI lúc `05:19:02 UTC` xác nhận EC2 và RDS đều `stopped`. Cost Explorer tách usage `$2.6519500061` và credit `-$2.6519519928`, đưa số ròng tháng 12 về `-$0.0000019867`. Transcript có mốc thời gian, kết quả chi phí và trạng thái tại [xác minh AWS ngày 01/01](evidence/aws-verification-2027-01-01.md).

### Sysbench throughput và cleanup ngày 01/01/2027

Repository mặc định của Amazon Linux 2023 không có package `sysbench`. Nhóm lấy source Sysbench 1.1.0 từ GitHub `akopytov/sysbench`, build và cài bằng `make install`. Lượt thử ban đầu phát hiện binary 1.1.0 đang nạp Lua scripts cũ, gây lỗi tương thích; sau khi cài đồng bộ binary và scripts, workload `oltp_read_only` chạy sạch 60 giây với 4 threads. Kết quả: 27.734 transactions, 462,17 TPS, 443.744 queries, 7.394,75 QPS, latency trung bình 8,65 ms và p95 10,46 ms, không có lỗi hoặc reconnect. TLS được xác nhận (`require_secure_transport=1`, cipher `TLS_AES_256_GCM_SHA384`); bảng `sbtest1` đã được xóa sau run. Transcript và thông số nằm trong [minh chứng Sysbench throughput](evidence/sysbench-throughput-attempt-2027-01-01.md).

## 2. Công việc đã thực hiện

### 2.1. Kiểm thử tích hợp và dữ liệu

Môi trường được mở qua AWS Academy Learner Lab bằng `Start Lab`, sau khi sẵn sàng chọn `AWS` để vào Console. EC2 `i-0dc324b919a49930a` dùng `LabInstanceProfile`/`LabRole` và được truy cập qua Systems Manager. RDS `database-1` chạy MySQL Community trong VPC dự án, không public. Kết nối từ EC2 tới RDS qua TCP/3306 đã thành công; client xác nhận TLS `TLS_AES_256_GCM_SHA384`.

Bảng `query_perf.bench_records` có 1.000.000 dòng. Hai composite index dùng cho nhóm truy vấn account/date và category/date. Kết quả trước/sau được đối chiếu để đảm bảo index không làm thay đổi kết quả SELECT.

### 2.2. Kết quả tối ưu truy vấn

Q3–Q10 được chạy lại ngày 30/12 bằng `EXPLAIN ANALYZE`, năm mẫu trước và năm mẫu sau cho mỗi truy vấn. Cả tám cặp trả kết quả khớp. Theo median ghi trong transcript ngày 30/12, thời gian giảm khoảng 95,33%–99,98%; bảng chi tiết và công thức nằm trong [kiểm kê truy vấn](query-inventory.md). Q1–Q2 được ghi theo minh chứng của các lượt chạy trước.

Q5 chạy thêm qua bốn worker đồng thời, mỗi worker năm lượt. Cả 20 lượt trả `COUNT(*)=1000`, `SUM(amount)=496200.00`. Một lần kiểm tra sau khi mở lab chỉ có một SELECT hợp lệ; bốn worker báo 0 lượt nên không tính vào benchmark. Ngày 01/01, workload Sysbench 1.1.0 riêng đã chạy sạch 60 giây với 4 threads, đạt 462,17 TPS/7.394,75 QPS; TLS và cleanup bảng thử đã được xác minh. Xem [minh chứng Sysbench throughput](evidence/sysbench-throughput-attempt-2027-01-01.md).

### 2.3. Monitoring, security và IaC

Slow-query log group `/aws/rds/instance/database-1/slowquery` nhận probe chẩn đoán `SELECT SLEEP(1.2)` với `Query_time=1.203179` giây, truy vấn đếm bảng có `Query_time=1.014592` giây, đồng thời ghi nhận mẫu table scan Q10. Probe chỉ xác minh đường log tới CloudWatch, không được tính là benchmark. Dashboard `mysql-query-performance-week3` hiển thị metric CPU/kết nối, read/write latency và slow-query events. Metric kết nối trung bình theo phút có lúc bằng 0 do thời lượng workload ngắn; không dùng điều này để kết luận không có truy vấn. Chi tiết SQL/TLS ở [transcript xác minh ngày 30/12 của Chiến](evidence/quytchin-sql-tls-rowcount-slowlog-2026-12-30.md).

RDS được xác nhận private, inbound TCP/3306 chỉ nhận từ EC2 client security group và Enhanced Monitoring tắt (`MonitoringInterval=0`). Lần kiểm tra ngày 01/01, API orderable options xác nhận Performance Insights không được hỗ trợ trên MySQL 8.4.13 / `db.t3.micro` trong `us-east-1`. EC2 dùng role/profile do Learner Lab cấp. CloudFormation tuần 3 tạo dashboard. Tuần 4 nhóm bổ sung [alarm CPU và kiểm tra hỗ trợ PI](evidence/monitoring-cost.md). Alarm theo dõi CPU trung bình từ 80% trong ba phút liên tiếp.

### 2.4. Dọn tài nguyên

Sau lượt kiểm thử ngày 30/12, EC2 được dừng. Lần kiểm tra cuối trong AWS Console cho thấy RDS `Stopped temporarily` với 0 connections và cảnh báo tự khởi động ngày 06/01/2027 lúc 18:24 UTC+7. Chi tiết trạng thái, SG và luồng vào Learner Lab ở [transcript xác minh tích hợp của Khánh](evidence/khanh-aws-integration-final-2026-12-30.md). Cost Explorer lúc đó hiển thị ước tính $2.22; truy vấn phân tách ngày 01/01 sau đó ghi nhận Usage `$2.6519500061` và Credit `-$2.6519519928`, với số ròng `-$0.0000019867`. Chi tiết ở [ghi nhận Cost Explorer](evidence/aws-cost-explorer-2026-12-30.md) và [xác minh AWS ngày 01/01](evidence/aws-verification-2027-01-01.md).

Trong lần rà soát ngày 31/12, EC2 `i-0dc324b919a49930a` được xác nhận `Stopped` sau lệnh stop. RDS `database-1` được xác nhận `Stopped temporarily` trên trang chi tiết đã tải đầy đủ. Cost Explorer ngày 01/01 đã tách được phí Usage và Credit, giải thích số ròng gần $0; Console Home `$2.40` là số current-month tại thời điểm hiển thị khác. Xem [ghi nhận AWS và chi phí ngày 31/12](evidence/khanh-aws-cost-cleanup-2026-12-31.md), [ghi nhận và ảnh minh chứng RDS](evidence/quytchin-rds-stopped-final-2026-12-31.md) và [xác minh AWS ngày 01/01](evidence/aws-verification-2027-01-01.md).

## 3. Công việc worklog đã thực hiện

Các đầu việc kỹ thuật được tách theo vai trò AWS/monitoring của Khánh và CSDL/SQL của Chiến, gắn với transcript và ảnh ở [danh mục minh chứng](evidence/README.md). [Worklog tuần 4](worklog.md) ghi tổng giờ do nhóm xác nhận; giờ theo ngày được phân chia theo đầu việc và minh chứng tương ứng.

| Ngày | Thành viên | Công việc đã thực hiện | Kết quả / minh chứng | Giờ thực tế |
|---|---|---|---|---:|
| 27/12 | Lê Phạm Quang Khánh | Rà checklist, IaC, tags, network và giới hạn Learner Lab | Checklist và template dashboard được đối chiếu; [README tuần 4](README.md), [CloudFormation](../week3/cloudformation/monitoring-dashboard.yaml) | 1,8 |
| 27/12 | Trần Quyết Chiến | Đo Q2 trước/sau covering index, kiểm tra plan và output | [Ghi chú benchmark](evidence/day1-aws-query-check.md), ảnh trước/sau trong [worklog](worklog.md) | 1,5 |
| 28/12 | Lê Phạm Quang Khánh | Kiểm tra EC2/RDS, TLS, security group, slow-query log và monitoring | EC2 dùng `LabInstanceProfile`, RDS private và TLS hoạt động; [ghi chú môi trường](evidence/khanh-aws-environment-2026-12-28.md) | 1,8 |
| 28/12 | Trần Quyết Chiến | Xác nhận row count, baseline Q2 và output SELECT | 1.000.000 dòng; output trước/sau khớp; [ghi chú baseline](evidence/quytchin-baseline-2026-12-28.md) | 1,8 |
| 29/12 | Lê Phạm Quang Khánh | Rà dashboard/logs, IAM, SG, tags và CloudFormation, kiểm tra cleanup | [CloudWatch](evidence/khanh-cloudwatch-2026-12-29.md), [security](evidence/khanh-security-2026-12-29.png), [audit](evidence/khanh-cloudwatch-audit-2026-12-29.png) | 2,1 |
| 29/12 | Trần Quyết Chiến | Đo Q2 và Q3–Q10 trước/sau bằng `EXPLAIN ANALYZE` và đối chiếu output | Năm mẫu mỗi phía; [Q2](evidence/quytchin-q2-benchmark-2026-12-29.md), [Q3–Q10](evidence/quytchin-q3-q10-benchmark-2026-12-29.md) | 2,2 |
| 30/12 | Lê Phạm Quang Khánh | Kiểm tra tích hợp TLS, SG, monitoring, dashboard và trạng thái tài nguyên | [Transcript tích hợp](evidence/khanh-aws-integration-final-2026-12-30.md), [cleanup](evidence/khanh-aws-cleanup-2026-12-30.md) | 2,3 |
| 30/12 | Trần Quyết Chiến | Chạy Q3–Q10 và Q5 concurrent; xác nhận TLS, row count và slow-query event | Q3–Q10 năm mẫu mỗi phía, Q5 4 workers × 5 lượt; [benchmark](evidence/quytchin-q3-q10-benchmark-2026-12-30.md), [workload](evidence/quytchin-concurrent-load-2026-12-30.md) | 2,5 |
| 31/12 | Lê Phạm Quang Khánh | Rà chi phí, dừng EC2 và kiểm tra trạng thái RDS | [Ghi nhận AWS/chi phí](evidence/khanh-aws-cost-cleanup-2026-12-31.md), [ảnh EC2 stopped](evidence/aws-2026-12-31-ec2-stopped.jpg) | 2,2 |
| 31/12 | Trần Quyết Chiến | Rà kết quả kỹ thuật, xác nhận RDS stopped và lưu minh chứng cuối | [Transcript RDS](evidence/quytchin-rds-stopped-final-2026-12-31.md), [ảnh RDS stopped](evidence/aws-2026-12-31-rds-stopped-final.jpg) | 1,9 |
| 01/01 | Lê Phạm Quang Khánh | Xác minh row count, indexes, TLS, CloudWatch delivery, cost và trạng thái tài nguyên cuối | [Transcript AWS ngày 01/01](evidence/aws-verification-2027-01-01.md) | 2,1 |
| 01/01 | Trần Quyết Chiến | Rà benchmark, workload, báo cáo tuần 4 và danh mục minh chứng | [Kiểm kê truy vấn](query-inventory.md), [báo cáo](report.md), [evidence index](evidence/README.md) | 2,1 |

## 4. Minh chứng

Danh mục được chia theo kết nối và kiểm thử, benchmark SQL, CloudWatch, bảo mật, tags/IaC và cleanup tại [week4/evidence/README.md](evidence/README.md). Những minh chứng chính:

- [Benchmark Q3–Q10 ngày 30/12](evidence/quytchin-q3-q10-benchmark-2026-12-30.md) và [ảnh benchmark](evidence/aws-2026-12-30-benchmark.jpg).
- [Workload Q5 bốn workers](evidence/quytchin-concurrent-load-2026-12-30.md).
- [Slow-query log và CloudWatch](evidence/aws-2026-12-30-cloudwatch-slowquery.png), [dashboard sau workload](evidence/aws-2026-12-30-dashboard-after-load.png), [metrics CLI](evidence/aws-2026-12-30-metrics.jpg), [ảnh metrics đã crop](evidence/aws-2026-12-30-metrics.png).
- [Kết quả kết nối TLS khi RDS đang chạy](evidence/aws-2026-12-30-end-to-end.png), [ảnh Console trạng thái RDS dừng cuối](evidence/aws-2026-12-30-rds-stopped-final.jpg), [transcript cleanup AWS ngày 30/12](evidence/khanh-aws-cleanup-2026-12-30.md).
- [Q5 validation sau khi mở lab](evidence/quytchin-rds-q5-post-start-validation-2026-12-30.md), có ghi rõ các worker 0 lượt không được tính vào workload.
- [SQL/TLS/slow log do Chiến xác minh](evidence/quytchin-sql-tls-rowcount-slowlog-2026-12-30.md) và [trạng thái tích hợp AWS cuối do Khánh xác minh](evidence/khanh-aws-integration-final-2026-12-30.md).
- [Kiểm tra chi phí và cleanup ngày 31/12](evidence/khanh-aws-cost-cleanup-2026-12-31.md); ghi nhận EC2 `Stopped`, RDS `database-1` `Stopped temporarily`; [transcript ngày 01/01](evidence/aws-verification-2027-01-01.md) phân tách Usage/Credit và số ròng.
- [Transcript kiểm tra AWS ngày 01/01](evidence/aws-verification-2027-01-01.md); xác nhận chính xác row count, index, TLS, PI support, tag/retention của log group và CLI xác nhận EC2/RDS đã `stopped`.
- [Sysbench throughput ngày 01/01](evidence/sysbench-throughput-attempt-2027-01-01.md); ghi cách xử lý lệch phiên bản, kết quả workload, TLS và cleanup.

## 5. Triển khai và cách tái lập

Sơ đồ luồng triển khai ở [architecture.md](architecture.md). Script benchmark Q3–Q10 là [`rds/benchmark-q3-q10.sh`](rds/benchmark-q3-q10.sh); các câu SQL đại diện trước, tạo index và sau tối ưu nằm trong thư mục [`rds/`](rds/). Dashboard được triển khai bằng template [CloudFormation tuần 3](../week3/cloudformation/monitoring-dashboard.yaml).

Trình tự tái lập: mở Learner Lab, chọn `Start Lab`, đợi trạng thái sẵn sàng, chọn `AWS`; kiểm tra region `us-east-1`; xác nhận EC2/RDS và profile; chạy benchmark qua SSM; xác minh log và dashboard; lưu output; cuối phiên dừng tài nguyên và kiểm tra trạng thái cuối bằng CLI hoặc Console.

## 6. Kế hoạch hoàn tất và nộp sản phẩm

| Bước | Việc cần làm tiếp | Điều kiện chốt |
|---|---|---|
| 1 | Cập nhật worklog theo ngày và tổng giờ nhóm xác nhận | Khánh 12,3 giờ; Chiến 12,0 giờ, đều đạt tối thiểu 8 giờ |
| 2 | Đối chiếu chi phí khi AWS cập nhật số liệu | Đã xác định Usage `$2.6519500061`, Credit `-$2.6519519928` và số ròng `-$0.0000019867`; chênh lệch chính xác với snapshot Console Home `$2.40` còn chưa xác định |
| 3 | Quay demo theo [kịch bản](demo-script.md), thời lượng không quá 10 phút | Video thật trình bày kiến trúc, truy vấn trước/sau, CloudWatch và trạng thái cleanup; phần này do thành viên quay sau |
| 4 | Rà lần cuối báo cáo, sơ đồ, minh chứng và kịch bản demo | Các tài liệu liên kết đúng, giới hạn thử nghiệm và phần video còn chờ quay được ghi rõ |

## 7. Giới hạn hiện tại

Workload scenario đã được chạy bằng Q5 với bốn worker × năm lượt và 20 kết quả khớp. Sysbench 1.1.0 cũng đã chạy `oltp_read_only` 60 giây, đạt 462,17 TPS và 7.394,75 QPS sau khi đồng bộ binary với Lua scripts; TLS, 0 lỗi/reconnect và cleanup bảng thử đã được xác minh. Worklog ghi Khánh 12,3 giờ và Chiến 12,0 giờ theo xác nhận của nhóm. Video demo được để nhóm quay sau; chênh lệch chính xác giữa hai cost view vẫn chưa xác định nên báo cáo ghi rõ đây là điểm chưa đối chiếu.

Lần kiểm tra ngày 01/01/2027 bổ sung xác nhận row count, index, TLS, cấu hình PI theo orderable options, tags/retention, cleanup, Cost Explorer và Sysbench throughput. Probe MySQL chạy qua SSM đã xuất hiện trong CloudWatch slow-query log lúc `05:13:41 UTC` với `Query_time=3.000286`; sau benchmark Sysbench, bảng thử đã được xóa, EC2 và RDS đều đã dừng. Cost Explorer ghi Usage `$2.6519500061`, Credit `-$2.6519519928` và số ròng `-$0.0000019867`; credit giải thích số ròng gần 0, nhưng chênh chính xác với Console Home `$2.40` chưa xác định. Worklog đã có tổng giờ tuần 4 theo xác nhận của nhóm; video demo còn chờ nhóm quay.

## 8. Hỗ trợ AI

Trong tuần 4, AI hỗ trợ viết Lua, gửi lệnh kiểm thử qua SSM, tạo alarm và biên tập kết quả. Nhóm cũng dùng AI để diễn giải yêu cầu, gợi ý cách tổ chức benchmark và minh chứng, hỗ trợ đọc output AWS CLI/CloudWatch, kiểm tra trạng thái trên AWS Console và lưu ảnh minh chứng theo yêu cầu, đồng thời hỗ trợ biên tập báo cáo. Các số liệu và trạng thái tài nguyên nêu trong báo cáo được đối chiếu với transcript, ảnh hoặc AWS Console; tài nguyên và phép đo được triển khai/chạy trên AWS Learner Lab. Trước khi bảo vệ, các thành viên cần rà lại câu lệnh, template và cấu hình để giải thích được từng phần.
