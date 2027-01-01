# Tuần 4 — Hoàn thiện sản phẩm

[Sysbench 180 giây](evidence/sysbench-million.md) trên 1.000.000 dòng của `bench_records` đạt 2.569,03 QPS với 4 luồng, p95 1,64 ms, 0 lỗi và 0 reconnect. [CloudWatch](evidence/monitoring-cost.md) ghi nhận CPU trung bình 99,35% trong phút 07:10 UTC. EC2 đã dừng trước khi CLI xác nhận RDS `stopped` lúc **07:16:44 UTC** ngày 01/01/2027. Hai mốc 05:19:02 và 06:57:38 UTC thuộc các phiên trước.

[CloudWatch ghi đủ 10/10 baseline](evidence/slowlog-q1-q10.md) trên 10 kết nối đồng thời lúc 07:33:50 UTC. Query_time từ 2,902243 đến 3,155056 giây, ngưỡng giữ nguyên 1 giây. [Ảnh sự kiện](evidence/slowlog-events-2027-01-01.jpg) và [ảnh xác nhận EC2/RDS dừng lúc 07:39:18 UTC](evidence/slowlog-stop-2027-01-01.jpg).

[Sysbench](evidence/sysbench-million-2027-01-01.jpg) · [Alarm CPU](evidence/cloudwatch-cpu-alarm-2027-01-01.jpg) · [EC2 và RDS đã dừng](evidence/ec2-rds-stopped-2027-01-01.jpg) · [Chi phí bốn tuần](evidence/cost-weeks-2027-01-01.jpg)

Tuần này nhóm kiểm thử lại sản phẩm trên AWS, hoàn thiện các phép đo truy vấn, rà chi phí và dọn tài nguyên. Sau đó nhóm chốt báo cáo, sơ đồ, minh chứng và video demo tối đa 10 phút.

## Cập nhật ngày 31/12/2026

Khánh rà trạng thái tài nguyên và chi phí trên AWS Console ở `us-east-1`. EC2 `i-0dc324b919a49930a` được tìm thấy đang chạy, gửi lệnh stop và xác nhận sau đó chuyển sang `Stopped`. Sau khi danh sách RDS tải đầy đủ, `database-1` được xác nhận `Stopped temporarily`; ảnh trạng thái cuối được lưu tại [minh chứng RDS](evidence/aws-2026-12-31-rds-stopped-final.jpg).

Cost Explorer kỳ tháng 12/2026 tách Usage `$2.6519500061` và Credit `-$2.6519519928`, để lại số ròng `-$0.0000019867` (xấp xỉ $0 sau credit). Phí sử dụng lớn nhất là RDS `$1.5060` và CloudWatch `$0.6667`. Console Home từng hiển thị current-month `$2.40` ở thời điểm khác; chênh lệch chính xác so với Usage Cost Explorer chưa đối chiếu được. Ghi nhận chi tiết nằm tại [xác minh AWS ngày 01/01](evidence/aws-verification-2027-01-01.md), cùng [ảnh Console EC2 `Stopped`](evidence/aws-2026-12-31-ec2-stopped.jpg) và [ảnh RDS `Stopped temporarily`](evidence/aws-2026-12-31-rds-stopped-final.jpg).

Video demo chưa quay theo kế hoạch để thực hiện sau. Kịch bản hiện có vẫn là bản chuẩn bị, không được tính là video hoàn thành.

## Bổ sung kiểm tra AWS ngày 01/01/2027

Đã build Sysbench 1.1.0 từ GitHub sau khi xác nhận repo mặc định của Amazon Linux 2023 không có package. Đồng bộ binary và Lua scripts bằng `make install`, rồi chạy `oltp_read_only` 60 giây với 4 threads: 462,17 TPS, 7.394,75 QPS, latency trung bình 8,65 ms, p95 10,46 ms, 0 lỗi/reconnect. TLS được xác minh, bảng benchmark đã cleanup, sau lượt 60 giây EC2/RDS `stopped` lúc 06:57:38 UTC. Chi tiết: [Sysbench throughput](evidence/sysbench-throughput-attempt-2027-01-01.md).

Trong phiên Learner Lab ở `us-east-1`, EC2 dùng `LabInstanceProfile` và SSM báo `Online`. RDS MySQL 8.4.13 là private, Enhanced Monitoring tắt, và API orderable options xác nhận Performance Insights không được hỗ trợ trên cấu hình `db.t3.micro` này. Truy vấn `COUNT(*)` trực tiếp xác nhận đúng 1.000.000 dòng; hai composite index và TLS `TLS_AES_256_GCM_SHA384` cũng được xác minh.

CloudFormation stack và dashboard vẫn tồn tại. Slow-query log group có tags `Project`/`Owner` và retention 30 ngày. Probe `SELECT SLEEP(3) AS log_probe` chạy qua SSM thành công và xuất hiện trong CloudWatch lúc 05:13:41 UTC với `Query_time=3.000286`. CLI trong phiên đầu lúc 05:19:02 UTC xác nhận EC2 và RDS đều `stopped`. Transcript tại [AWS verification ngày 01/01](evidence/aws-verification-2027-01-01.md).

## Cập nhật ngày 30/12/2026

Theo luồng đã dùng trong các phiên trước, Learner Lab được mở bằng `Start Lab`, sau khi lab sẵn sàng thì chọn `AWS` để vào Console vùng `us-east-1`. Trong phiên hôm nay, EC2 `i-0dc324b919a49930a` được kiểm tra qua SSM, RDS `database-1` được bật để xác minh kết nối rồi mới dừng tài nguyên sau kiểm tra.

- Kết nối MySQL từ EC2 qua TCP/3306 thành công, phiên làm việc xác nhận TLS `TLS_AES_256_GCM_SHA384`.
- Xác nhận bảng `query_perf.bench_records` có 1.000.000 dòng và hai composite index cho các trường account/category, ngày tạo, trạng thái và amount đang tồn tại.
- Enhanced Monitoring đang tắt (`MonitoringInterval=0`), RDS không public; EC2 dùng `LabInstanceProfile`. API orderable options xác nhận Performance Insights không được hỗ trợ với MySQL 8.4.13 / `db.t3.micro` ở `us-east-1`.
- Dashboard `mysql-query-performance-week3` và slow-query log group tồn tại. Probe `SELECT SLEEP(2)` xuất hiện trong CloudWatch Logs ngày 30/12 với `Query_time=2.001164` giây.
- Chạy lại workload Q3–Q10 trên EC2 qua SSM, mỗi truy vấn có 5 mẫu `EXPLAIN ANALYZE` trước và 5 mẫu sau. Cả 8 truy vấn đều trả `RESULT_MATCH`; kế hoạch sau tối ưu dùng covering index range scan và transcript ghi `ALL_Q3_Q10_COMPLETED`.
- Median trước/sau (ms): Q3 350/0,0809, Q4 353/16,5, Q5 278/0,51, Q6 304/5,13, Q7 340/0,361, Q8 360/7,97, Q9 343/0,434, Q10 507/4,05. Bảng [query inventory](query-inventory.md) đã được đồng bộ theo transcript mới nhất ngày 30/12. Chi tiết ở [benchmark Q3–Q10 ngày 30/12](evidence/quytchin-q3-q10-benchmark-2026-12-30.md) và [ảnh CloudShell benchmark](evidence/aws-2026-12-30-benchmark.jpg).
- Chạy thêm Q5 đồng thời bằng 4 workers, mỗi worker 5 lượt. Cả 20 lượt trả `COUNT(*)=1000`, `SUM(amount)=496200.00`; thời gian mỗi lượt 38–247 ms. Transcript ở [workload đồng thời ngày 30/12](evidence/quytchin-concurrent-load-2026-12-30.md). Đây là tải ngắn, không phải throughput benchmark kéo dài.
- Sau khi mở lại Learner Lab, chạy một SELECT Q5 qua SSM, nhận `COUNT(*)=1000` và `SUM(amount)=496200.00`. Lần này chỉ xác minh truy vấn đọc dữ liệu; bốn dòng worker báo 0 lượt nên không tính thành benchmark. Transcript ở [kiểm tra Q5 sau khi mở lab](evidence/quytchin-rds-q5-post-start-validation-2026-12-30.md). Trong lần mở lại gần nhất, EC2 đã được xác nhận `Stopped` và RDS `Stopped temporarily` sau khi kiểm tra xong.
- Slow-query log có probe `SELECT SLEEP(2)` (2,001164 giây) và truy vấn Q10 table scan (1,851818 giây, đọc 1.000.000 dòng). CloudWatch metrics RDS trong cùng khung giờ có CPU trung bình từng phút và `DatabaseConnections` ghi nhận 1 kết nối ở phút 09:41 UTC.
- Dashboard được mở và refresh sau workload; có widget CPU/active connections, read/write latency và bảng recent slow-query events. CLI ghi CPU averages 15,00%, 19,61%, 8,21%, 5,51% và 6,08% trong các phút 10:00–10:04 UTC. Metric `DatabaseConnections` trả trung bình 0,0 trong các phút đó; workload ngắn không tạo mức trung bình có thể quan sát rõ ở chu kỳ một phút.
- Sau lượt workload ngày 30/12, AWS CLI ghi nhận EC2 `i-0dc324b919a49930a` và RDS `database-1` ở trạng thái `stopped`; RDS security group chỉ cho TCP/3306 từ EC2 client security group, không có IPv4 CIDR mở. Ở lần mở lại Learner Lab gần nhất để tiếp tục rà soát, EC2 đã được xác nhận `Stopped`. RDS đã rời `Backing-up`; sau lệnh `Stop temporarily`, Console xác nhận `Stopped temporarily` với 0 connections. AWS cảnh báo RDS sẽ tự khởi động lại ngày 06/01/2027 lúc 18:24 UTC+7.
- Bản ghi kiểm tra SQL/TLS/slow log và trạng thái cuối được tách tại [transcript SQL/TLS/log của Chiến](evidence/quytchin-sql-tls-rowcount-slowlog-2026-12-30.md) và [transcript tích hợp AWS của Khánh](evidence/khanh-aws-integration-final-2026-12-30.md). AWS Console hiện xác nhận RDS `Stopped temporarily`, 0 connections, tự khởi động lại 06/01/2027 lúc 18:24 UTC+7.
- Workload scenario đã chạy gồm Q3–Q10 với 5 mẫu trước/sau và Q5 ngắn bằng 4 workers × 5 lượt, 20 output khớp. Sysbench throughput 60 giây được bổ sung ngày 01/01; chi tiết và số liệu ở [evidence Sysbench](evidence/sysbench-throughput-attempt-2027-01-01.md). Cost Explorer lúc 30/12 hiển thị ước tính $2.22; lần đối chiếu ngày 01/01 tách Usage `$2.6519500061` và Credit `-$2.6519519928`, số ròng `-$0.0000019867`. Chi tiết tại [ghi nhận Cost Explorer](evidence/aws-cost-explorer-2026-12-30.md) và [xác minh AWS ngày 01/01](evidence/aws-verification-2027-01-01.md).

Minh chứng hôm nay: [kiểm tra cấu hình AWS và log slow query](evidence/aws-2026-12-30-cloudwatch-slowquery.png), [kết nối TLS và cấu hình khi RDS đang chạy để kiểm thử](evidence/aws-2026-12-30-end-to-end.png), [ảnh trạng thái RDS dừng cuối](evidence/aws-2026-12-30-rds-stopped-final.jpg), [benchmark Q3–Q10 và đối chiếu kết quả](evidence/quytchin-q3-q10-benchmark-2026-12-30.md), [workload đồng thời](evidence/quytchin-concurrent-load-2026-12-30.md), [ảnh kết quả benchmark](evidence/aws-2026-12-30-benchmark.jpg), [ảnh CloudWatch metrics qua CLI](evidence/aws-2026-12-30-metrics.jpg), [ảnh CLI đã cắt phần giao diện trình duyệt](evidence/aws-2026-12-30-metrics.png), [ảnh dashboard sau workload](evidence/aws-2026-12-30-dashboard-after-load.png), [transcript cleanup EC2/RDS](evidence/khanh-aws-cleanup-2026-12-30.md).

## Kết quả đến hết ngày 29/12/2026

Nhóm đã mở lại môi trường AWS Academy ở `us-east-1`, xác nhận RDS MySQL hoạt động, kết nối từ EC2 qua Session Manager và kiểm tra bảng `query_perf.bench_records` có 1.000.000 dòng. Tài khoản và dữ liệu đăng nhập không được ghi vào tài liệu.

Với truy vấn lọc `category_id=120` trong năm 2024 và nhóm theo `status`, lần đo ngày 27/12 là khoảng 355 ms khi table scan 1.000.000 dòng và 0,90 ms khi dùng covering index range scan đọc 1.000 dòng. Ngày 28/12, lượt đo đầu là 544 ms và 5,68 ms, lượt đo lặp là 346 ms và 14,6 ms. Hai SELECT chạy thường với và không dùng index trả cùng kết quả (`status=0`, `SUM(amount)=496200.00`). Đây là các mẫu đơn lẻ, chưa phải median. Ảnh: [trước index](evidence/quytchin-q2-before-index-2026-12-27.png), [sau index ngày 27/12](evidence/quytchin-q2-after-index-2026-12-27.png), [sau index ngày 28/12](evidence/quytchin-q2-after-index-2026-12-28.png).

Sau khi kiểm tra, nhóm gửi lệnh dừng RDS và EC2. Output AWS CLI lúc gửi lệnh ghi EC2 chuyển `running` sang `stopping` và RDS báo `stopping`. Sau đó AWS Console xác nhận EC2 `Stopped` và RDS `Stopped temporarily`. Xem [ảnh transcript dọn tài nguyên](evidence/khanh-aws-cleanup-2026-12-28.png) và [ảnh Console/CloudShell](evidence/khanh-rds-stopping-2026-12-28.png). Chi tiết benchmark ngày 27/12 được lưu tại [minh chứng kiểm tra AWS](evidence/day1-aws-query-check.md).
Ngày 28/12, nhóm xác nhận lại EC2/RDS qua AWS CLI, kiểm tra SG, CloudWatch Logs và kết nối TLS từ EC2. RDS có 1.000.000 dòng trong `query_perf.bench_records`. EC2 không có `sysbench`, nên chưa đo concurrency/throughput bằng công cụ này. Chi tiết nằm tại [kiểm tra môi trường của Khánh](evidence/khanh-aws-environment-2026-12-28.md) và [baseline của Chiến](evidence/quytchin-baseline-2026-12-28.md).

Ngày 29/12, Q2 được chạy 5 lần mỗi phía bằng `EXPLAIN ANALYZE`. Table scan trước tối ưu có median 371 ms và đọc 1.000.000 dòng; covering index range scan có median 0,915 ms và đọc 1.000 dòng. Hai SELECT có và không ép index trả cùng kết quả. Chênh lệch median là 99,75%, tương đương khoảng 405,5 lần. Nhóm cũng kiểm tra dashboard CloudWatch: hai biểu đồ metric RDS có dữ liệu và Logs Insights hiển thị probe `SELECT SLEEP(2)` lúc 08:03:13 UTC với thời gian truy vấn 2,002410 giây. Rà soát bổ sung lúc 11:29 UTC xác nhận stack `CREATE_COMPLETE`, dashboard và slow-query log group tồn tại, stack/RDS có tags `Project` và `Owner`, hiện không có alarm và template không tạo alarm. Chi tiết ở [benchmark Q2 ngày 29/12](evidence/quytchin-q2-benchmark-2026-12-29.md) và [kiểm tra CloudWatch của Khánh](evidence/khanh-cloudwatch-2026-12-29.md).

Cuối ngày 29/12, Q3–Q10 cũng được đo đủ năm lần mỗi phía bằng `EXPLAIN ANALYZE`. Baseline đọc khoảng 1.000.000 dòng; sau tối ưu, các covering index account/category đọc từ 1 đến 20.000 dòng tùy truy vấn. Cả tám cặp output đều khớp. Bảng có đủ câu truy vấn, index, kế hoạch, median, mức cải thiện và đối chiếu tại [query-inventory.md](query-inventory.md); samples và transcript đầy đủ tại [benchmark Q3–Q10](evidence/quytchin-q3-q10-benchmark-2026-12-29.md). Ảnh CloudShell tổng thể tại [minh chứng Q3–Q10](evidence/quytchin-q3-q10-benchmark-2026-12-29.png), ảnh cận cảnh theo nhóm tại [Q3–Q6](evidence/quytchin-q3-q6-cloudshell-2026-12-29.png) và [Q7–Q10](evidence/quytchin-q7-q10-cloudshell-2026-12-29.png). Tổng số truy vấn có kết quả trước/sau hiện là 10/10, gồm Q1 từ tuần 3, Q2 và Q3–Q10.

| Hạng mục | Trạng thái hiện tại |
|---|---|
| Kiểm tra RDS, EC2, SG, TLS, log path và dữ liệu | Ngày 01/01 xác nhận lại 1.000.000 dòng, indexes, TLS, SSM và cấu hình RDS; CLI xác nhận EC2/RDS `stopped` trong phiên đầu lúc 05:19:02 UTC |
| Truy vấn category/date | Ngày 29/12 đã đo 5 lần mỗi phía, tính median và xác nhận SELECT output khớp |
| Tổng số truy vấn có kết quả trước/sau | 10/10, tính cả Q1 từ tuần 3; Q2–Q10 đã có năm lần đo mỗi phía và kiểm tra output |
| CloudWatch, IAM, security group, monitoring, tags và template | Stack/dashboard còn tồn tại; probe `SELECT SLEEP(3)` xuất hiện trong slow-query log lúc 05:13:41 UTC; tags và retention 30 ngày đã xác minh. Enhanced Monitoring tắt; orderable options báo PI không được hỗ trợ trên lớp DB hiện tại |
| Sysbench hoặc workload tương đương | Sysbench 4 luồng trên `bench_records` một triệu dòng trong 180 giây, 462.431 SELECT, 2.569,03 QPS, p95 1,64 ms, 0 lỗi và 0 reconnect |
| Chi phí và cleanup | [Chi phí 04/12–01/01](evidence/monitoring-cost.md) tạm tính 2,65195 USD trước credit, 0,00 USD sau credit. AWS chưa trả nhóm phí ngày 01/01. EC2/RDS đã dừng, xác nhận sau lượt slow log lúc 07:39:18 UTC. |
| Báo cáo, sơ đồ và kịch bản demo | Nội dung đã hoàn thiện tại [report](report.md), [architecture](architecture.md) và [demo script](demo-script.md); video demo được nhóm quay sau |
| Worklog theo giờ thực tế | [Worklog tuần 4](worklog.md) chia đầu việc theo ngày và vai trò; Khánh 12,3 giờ, Chiến 12,0 giờ, đều trên mức tối thiểu 8 giờ |

Chi tiết từng truy vấn và số đo hiện có nằm tại [query-inventory.md](query-inventory.md).

## Checklist tuần 4

| Hạng mục | Điều kiện hoàn tất | Bằng chứng cần có | Trạng thái |
|---|---|---|---|
| Kiểm thử đầu-cuối | EC2 kết nối RDS bằng TLS; chạy workload; slow query tới CloudWatch; dashboard hiển thị log/metric; security group đúng thiết kế | Transcript CLI/SSM và ảnh AWS Console/CloudShell | Đã có event ngày 30/12 và probe mới ngày 01/01 lúc 05:13:41 UTC; EC2/RDS được xác nhận `stopped` trong phiên đầu lúc 05:19:02 UTC |
| Tối ưu truy vấn | Ít nhất 10 truy vấn được phân tích/tối ưu; có EXPLAIN và phép đo trước/sau; xác minh output | SQL, transcript benchmark và bảng tổng hợp | Hoàn thành 10/10; Q1–Q2 có minh chứng trước đó, Q3–Q10 có năm lượt mỗi phía và output khớp ngày 29/12 |
| Dữ liệu và workload | Xác nhận ít nhất 1.000.000 dòng; mô tả workload; thử sysbench hoặc ghi rõ giới hạn và phương án thay thế | Row count, lệnh/kịch bản và output | Đã xác nhận 1.000.000 dòng; Q5 có 4 workers × 5 lượt, output khớp. Sysbench 4 luồng trên `bench_records` một triệu dòng trong 180 giây, 462.431 SELECT, 2.569,03 QPS, p95 1,64 ms, 0 lỗi và 0 reconnect |
| Bảo mật và monitoring | Kiểm tra TLS, SG, slow log, CloudWatch log event/dashboard; Enhanced Monitoring tắt; xác minh PI nếu khả dụng | Cấu hình và transcript tương ứng | TLS, SG và dashboard có minh chứng; ngày 01/01 PI không khả dụng trên `db.t3.micro`, Enhanced Monitoring tắt, log group có tags/retention 30 ngày và probe mới có event CloudWatch |
| Chi phí và dọn tài nguyên | Đối chiếu chi phí và dừng tài nguyên | AWS CLI | [Chi phí 04/12–01/01](evidence/monitoring-cost.md) tạm tính 2,65195 USD trước credit, 0,00 USD sau credit. AWS chưa trả nhóm phí ngày 01/01. EC2/RDS đã dừng. |
| Báo cáo, sơ đồ, demo | Báo cáo theo cấu trúc tuần 1/2; sơ đồ khớp triển khai; demo không quá 10 phút | Report, sơ đồ, video | Report, sơ đồ và kịch bản đã soạn; video thật còn thiếu |
| Worklog | Mỗi thành viên có ít nhất 8 giờ; ghi ngày, người, công việc, kết quả và giờ thực tế | Worklog tuần 4 | Khánh 12,3 giờ; Chiến 12,0 giờ; đạt yêu cầu giờ tuần 4 |

## Công việc theo ngày

| Ngày | Khánh (24110247) | Chiến (24110171) | Đầu ra chung |
|---|---|---|---|
| 27/12 | Rà checklist, IaC, tags, network và giới hạn Learner Lab | Đo Q2 trước/sau covering index, kiểm tra execution plan và output | Checklist và baseline Q2 |
| 28/12 | Kiểm tra EC2/RDS, TLS, security group và log path | Chạy baseline workload, xác nhận dữ liệu và kiểm tra khả năng dùng sysbench | Baseline, trạng thái môi trường và giới hạn công cụ |
| 29/12 | Rà CloudWatch dashboard/log group, alarm nếu phù hợp phạm vi lab, template và tags | Đo Q2–Q10, so EXPLAIN, thời gian và tính đúng trước/sau | Bảng đủ Q1–Q10, có index/phương pháp, EXPLAIN, median, mức cải thiện và kiểm tra output; hoàn tất 10/10 |
| 30/12 | Phối hợp chạy kiểm thử tích hợp AWS, xử lý cấu hình | Chạy lại workload, đối chiếu slow log/EXPLAIN | Bằng chứng E2E và lỗi đã xử lý |
| 31/12 | Rà chi phí và tài nguyên, thu bằng chứng trước cleanup | Rà nội dung kỹ thuật, xác nhận trạng thái cuối RDS và lưu minh chứng | EC2 `Stopped`, RDS `Stopped temporarily`, cập nhật chi phí khả dụng; video để thực hiện sau |
| 01/01 | Rà TLS, alarm CPU, chi phí và cleanup | Tổng hợp Sysbench trên một triệu dòng, đối chiếu CPU và cập nhật báo cáo | Worklog, ảnh AWS và bảng chi phí tạm tính |

Worklog ghi tổng giờ thực tế theo xác nhận của nhóm: Khánh **12,3 giờ**, Chiến **12,0 giờ**. Phân chia ngày và nội dung đầu việc chi tiết nằm trong [worklog tuần 4](worklog.md).

## Bằng chứng

- Lưu ảnh Console/CloudShell rõ nét, mỗi ảnh chứng minh một kết quả. Cắt thanh địa chỉ/link web và vùng ChatGPT debug, giữ nguyên nội dung AWS cùng các thông tin rubric cần thấy.
- Không ghép ảnh, sửa chữ/số hoặc che trạng thái AWS. Nếu cần account ID, region, thời gian thì giữ trong vùng AWS hoặc bổ sung transcript CLI.
- Mỗi ảnh/transcript phải được liên kết từ báo cáo hoặc danh mục evidence và mô tả cụ thể điều nó xác minh.
- Phân biệt kết quả cũ với kết quả tuần 4; không dùng ảnh ngày 25/12 để khẳng định trạng thái ngày 27/12.
- [Transcript AWS ngày 01/01](evidence/aws-verification-2027-01-01.md): row count, indexes, TLS, PI support, tags/retention, slow-query event mới và cleanup.
- Minh chứng ngày 29/12: [benchmark Q2 CloudShell](evidence/quytchin-q2-benchmark-2026-12-29.png), [benchmark Q3–Q10 CloudShell](evidence/quytchin-q3-q10-benchmark-2026-12-29.png), ảnh nhóm [Q3–Q6](evidence/quytchin-q3-q6-cloudshell-2026-12-29.png) và [Q7–Q10](evidence/quytchin-q7-q10-cloudshell-2026-12-29.png), [dashboard CloudWatch với slow-query event](evidence/khanh-cloudwatch-dashboard-2026-12-29.png), [rà soát alarm, tags, stack và log group](evidence/khanh-cloudwatch-audit-2026-12-29.png), [IAM và security groups](evidence/khanh-security-2026-12-29.png), [xác minh RDS/EC2 đã stopped lúc 11:53:35 UTC](evidence/khanh-final-aws-cleanup-2026-12-29.png).

## Ghi nhận công cụ hỗ trợ

Nhóm có sử dụng công cụ AI để tham khảo, rà soát nội dung và hỗ trợ xử lý lỗi. Các cấu hình, lệnh chạy và kết quả trong báo cáo cần được thành viên kiểm tra lại và giải thích được khi bảo vệ.
