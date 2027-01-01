# BÁO CÁO TUẦN 4

**Tối ưu hiệu năng truy vấn MySQL trên Amazon RDS**

Đồ án Điện toán đám mây · Nhóm Databases

> **Kết quả chính** — Nhóm đã tối ưu 10 truy vấn trên 1.000.000 dòng. Cả 10 truy vấn giữ nguyên kết quả, thời gian thực thi trung vị giảm từ 95,326% đến 99,977%. Khi chạy bốn luồng đọc trong ba phút, hệ thống xử lý trung bình 2.569,03 truy vấn/giây.

[**Xem video demo**](https://drive.google.com/file/d/11pPldArH_2yvWLQnyPxlfQ0tiaG-5c9i/view?usp=drive_link) · [Mã nguồn GitHub](https://github.com/itsqkhanh06/mysql-query-performance-optimization) · [Sơ đồ kiến trúc](architecture.md) · [Bảng đo gốc](query-inventory.md)

## 1. Thông tin chung

| Thông tin | Nội dung |
|:---|:---|
| Học phần | Cloud Computing đợt 2, học kỳ 1 năm học 2026–2027 |
| Đề tài | [760 – MySQL query performance optimization: index, EXPLAIN, slow query log](https://projects-fit.hcmute.edu.vn/?view=student-mytopic&topic=760) |
| Giảng viên hướng dẫn | Huỳnh Xuân Phụng |
| Thời gian thực hiện tuần 4 | 27/12/2026 – 01/01/2027 |
| Môi trường | AWS Academy Learner Lab, tài khoản `637423272984`, vùng `us-east-1` |

| Thành viên | MSSV | GitHub | Trách nhiệm chính | Giờ |
|:---|:---:|:---|:---|---:|
| Lê Phạm Quang Khánh | 24110247 | itsqkhanh06 | Kiến trúc, hạ tầng AWS, bảo mật, tích hợp, giám sát và chi phí | 12,3 |
| Trần Quyết Chiến | 24110171 | QuytChin | Dữ liệu MySQL, thiết kế chỉ mục, kiểm tra kết quả và đo hiệu năng | 12,0 |
| **Tổng cộng** | | | | **24,3** |

## 2. Phạm vi và mức độ hoàn thành yêu cầu tuần 4

Ở tuần 3, nhóm đã kiểm chứng hiệu quả của chỉ mục trên truy vấn Q1. Trong tuần 4, nhóm đánh giá thêm chín truy vấn để kiểm tra hiệu quả khi thay đổi điều kiện lọc, khoảng thời gian và phép tổng hợp. Nhóm cũng kiểm tra khả năng ghi nhận truy vấn chậm khi nhiều kết nối cùng truy cập RDS.

| Yêu cầu của GVHD | Kết quả cuối cùng | Đánh giá |
|:---|:---|:---|
| Kiểm thử toàn bộ hệ thống | EC2 truy cập RDS qua TLS, CloudWatch Logs ghi nhận đủ 10 mã truy vấn | Đạt |
| Đo ít nhất 10 truy vấn trước và sau tối ưu | Mỗi phương án có 5 lần đo cho từng truy vấn, 10/10 cặp kết quả trùng khớp | Đạt |
| Thử tải và nêu giới hạn | Sysbench chạy 180 giây trên bảng chính, ghi nhận thông lượng, độ trễ, lỗi và CPU | Đạt trong phạm vi tải đọc |
| Đối soát chi phí và dọn tài nguyên | Nhóm đã đối soát chi phí đến hết 31/12/2026 và dừng EC2, RDS sau kiểm thử. Chi phí ròng sau tín dụng là 0,00 USD (làm tròn). | Đã đối soát theo dữ liệu có khi nộp |
| Báo cáo và video tối đa 10 phút | Báo cáo có sơ đồ, số liệu, mã nguồn và ảnh minh chứng. Video dài **6 phút 31 giây**, xem tại mục 11. | Đạt |
| Worklog tối thiểu 8 giờ/người | Cả hai có nhật ký và commit trong sáu ngày làm việc | Đạt |

## 3. Công việc và worklog đã thực hiện theo ngày

### 3.1. Lê Phạm Quang Khánh — Hạ tầng và tích hợp AWS

| Ngày | Công việc | Kết quả | Giờ | Commit |
| :---: | :--- | :--- | ---: | ---: |
| 27/12 | Rà mẫu CloudFormation, mạng, nhãn và giới hạn lab | Xác định các cấu hình cần kiểm chứng trên AWS | 1,8 | 3 |
| 28/12 | Kiểm tra EC2, RDS, TLS và security group | Xác nhận đường kết nối riêng và vị trí lưu log | 1,8 | 1 |
| 29/12 | Rà dashboard, IAM, nhãn và mẫu CloudFormation | Đối chiếu cấu hình triển khai và trạng thái cuối phiên | 2,1 | 4 |
| 30/12 | Kiểm tra luồng EC2 → RDS → CloudWatch | Xác nhận kết nối mã hóa, nhật ký và chỉ số giám sát | 2,3 | 17 |
| 31/12 | Đối soát chi phí và dừng máy khách | Lưu trạng thái EC2 và kết quả rà soát RDS | 2,2 | 3 |
| 01/01 | Kiểm tra TLS, log, cảnh báo CPU và chi phí bốn tuần | Đối chiếu chỉ số CPU, lưu trạng thái dừng của EC2 và RDS | 2,1 | 8 |
| **Tổng** |  |  | **12,3** | **36** |

### 3.2. Trần Quyết Chiến — Cơ sở dữ liệu và kiểm thử hiệu năng

| Ngày | Công việc | Kết quả | Giờ | Commit |
| :---: | :--- | :--- | ---: | ---: |
| 27/12 | Đo Q2 với hai kế hoạch truy cập | Xác định chỉ mục theo danh mục và cách kiểm tra đầu ra | 1,5 | 2 |
| 28/12 | Đếm số dòng và kiểm tra kết quả Q2 | Xác nhận dữ liệu nền và đầu ra trước/sau tối ưu | 1,8 | 2 |
| 29/12 | Đo Q2–Q10, mỗi phương án năm lần | Có kế hoạch thực thi, thời gian và kết quả đối chiếu | 2,2 | 7 |
| 30/12 | Chạy lại Q3–Q10 và chạy đồng thời Q5 | Xác nhận 20 lượt Q5 trả dữ liệu giống nhau | 2,5 | 8 |
| 31/12 | Rà đầu ra SQL và trạng thái RDS | Lưu ảnh và lệnh xác nhận RDS đã dừng | 1,9 | 3 |
| 01/01 | Đối chiếu log Q1–Q10 và tổng hợp hai lượt Sysbench | Xác nhận đủ 10 sự kiện, thông lượng và độ trễ trên bảng chính | 2,1 | 11 |
| **Tổng** |  |  | **12,0** | **33** |

### 3.3. Đối chiếu nhật ký với GitHub

Nhóm ghi thời lượng theo [worklog](worklog.md). Số commit tính đến phiên bản `df90c86`, trước khi xuất bản báo cáo tổng kết. Cột commit phản ánh số lần ghi nhận thay đổi của từng tài khoản trong ngày. Thời gian chạy thử, chờ dịch vụ và kiểm tra kết quả được theo dõi bằng nhật ký công việc. Hai nguồn Git trên máy và [lịch sử GitHub](https://github.com/itsqkhanh06/mysql-query-performance-optimization/commits/df90c866b9275033c44e1721aa322231b62cc6eb/) cùng trỏ đến phiên bản `df90c86` khi đối chiếu.

## 4. Kiến trúc và cấu hình AWS đã triển khai

Khánh triển khai máy khách kiểm thử trên EC2 trong VPC của nhóm. Chiến chạy các lệnh MySQL và Sysbench từ máy khách này. RDS tiếp nhận truy vấn qua mạng riêng, còn CloudWatch lưu nhật ký và hiển thị các chỉ số hoạt động.

```mermaid
flowchart LR
  A["Systems Manager"] -->|Run Command| B["EC2 · t3.micro"]
  B -->|TLS · TCP 3306| C["RDS MySQL · database-1"]
  C -->|Slow query log| D["CloudWatch Logs"]
  C -->|CPU và độ trễ| E["CloudWatch Dashboard"]
  D --> E
  C -->|CPUUtilization| F["CloudWatch Alarm"]
  G["CloudFormation"] --> E
```

| Thành phần | Cấu hình đã triển khai | Mục đích |
|:---|:---|:---|
| Amazon EC2 | `i-0dc324b919a49930a`, `t3.micro` | Chạy MySQL client, Bash, Lua và Sysbench |
| Quyền truy cập | `LabRole`, `LabInstanceProfile`, Systems Manager Run Command | Sử dụng quyền có sẵn trong Learner Lab |
| Amazon RDS | `database-1`, MySQL 8.4.13, `db.t3.micro`, 20 GiB gp2 | Lưu dữ liệu và thực thi truy vấn |
| Dữ liệu | `query_perf.bench_records`, 1.000.000 dòng | Dùng chung cho phép đo SQL và thử tải chính |
| Kết nối | `PubliclyAccessible=false`, TCP 3306 từ nhóm bảo mật EC2 | Giới hạn nguồn truy cập cơ sở dữ liệu |
| Nhật ký | `/aws/rds/instance/database-1/slowquery`, lưu 30 ngày | Tra cứu thời gian chạy và số dòng đã xét |
| Giám sát | `mysql-query-performance-week3` và `mysql-week4-db1-cpu` | Theo dõi CPU, kết nối, độ trễ và cảnh báo CPU |

[Sơ đồ triển khai chi tiết](architecture.md) · [Cấu hình EC2 và RDS](evidence/khanh-aws-environment-2026-12-28.md)

## 5. Kết quả kiểm thử tổng thể hệ thống

### 5.1. Kiểm tra luồng EC2 → RDS → CloudWatch

| Bước kiểm tra | Thao tác | Kết quả quan sát | Đánh giá |
|---:|:---|:---|:---:|
| 1 | Khánh gửi lệnh tới EC2 qua Systems Manager | Run Command trả về `Success` | Đạt |
| 2 | Khánh kiểm tra nguồn truy cập cổng 3306, Chiến kiểm tra `Ssl_cipher` trên phiên MySQL | Phiên kết nối dùng TLS, RDS không mở công khai | Đạt |
| 3 | Chiến chạy `COUNT(*)` trên bảng chính | Đủ 1.000.000 dòng | Đạt |
| 4 | Chiến kiểm tra cấu hình ghi log toàn cục và phiên làm việc | `slow_query_log=ON`, `long_query_time=1`, `log_output=FILE` | Đạt |
| 5 | Chiến chạy 10 câu SQL có mã nhận diện, Khánh đối chiếu trên CloudWatch | Tìm thấy đủ mã từ `FIT760R1_Q01` đến `FIT760R1_Q10` | Đạt |
| 6 | Nhóm đối chiếu thời gian chạy Sysbench với biểu đồ CPU | Có hai mẫu CPU trọn phút trong khoảng chạy tải | Đạt |
| 7 | Nhóm kiểm tra trạng thái sau khi kết thúc phiên thử nghiệm | EC2 và RDS cùng ở trạng thái `stopped` | Đạt |

### 5.2. Xác nhận 10 truy vấn trong slow query log

Nhóm mở 10 kết nối đồng thời, mỗi kết nối chạy một truy vấn với `IGNORE INDEX` để tái hiện kế hoạch quét bảng. Mỗi câu SQL có mã riêng để tìm đúng sự kiện trong CloudWatch. Nhóm giữ ngưỡng một giây và không dùng `SLEEP` để tạo độ trễ.

| Mã sự kiện | Thời gian (giây) | Số dòng đã xét |
| :--- | ---: | ---: |
| FIT760R1_Q01 | 3,155056 | 1.000.005 |
| FIT760R1_Q02 | 3,061619 | 1.000.000 |
| FIT760R1_Q03 | 2,925789 | 1.000.001 |
| FIT760R1_Q04 | 3,053761 | 1.000.005 |
| FIT760R1_Q05 | 2,902243 | 1.000.000 |
| FIT760R1_Q06 | 2,934921 | 1.000.010 |
| FIT760R1_Q07 | 3,065632 | 1.000.001 |
| FIT760R1_Q08 | 3,093009 | 1.000.005 |
| FIT760R1_Q09 | 2,987185 | 1.000.001 |
| FIT760R1_Q10 | 2,911637 | 1.000.000 |

CloudWatch ghi nhận cả 10 sự kiện lúc **07:33:50 UTC ngày 01/01/2027**. Khi 10 kết nối cùng quét bảng, mỗi truy vấn mất khoảng 2,9–3,2 giây. Các số liệu này chứng minh đường truyền log hoạt động dưới tải. Mục 6 dùng các lần chạy riêng để đo tác động của chỉ mục.

[Ảnh CloudWatch Logs](evidence/slowlog-events-2027-01-01.jpg) · [Đầu ra SSM](evidence/slowlog-detail-2027-01-01.jpg) · [Bảng đối chiếu từng sự kiện](evidence/slowlog-q1-q10.md)

## 6. Kết quả tối ưu 10 truy vấn MySQL

### 6.1. Phương pháp đo

Chiến sử dụng kết quả Q1 đã đo ở tuần 3 và kết quả Q2–Q10 ở tuần 4. Với mỗi truy vấn, nhóm giữ nguyên điều kiện lọc và phép tổng hợp, so sánh kế hoạch quét bảng với kế hoạch sử dụng chỉ mục. Khi chỉ mục đã tồn tại, nhóm dùng `IGNORE INDEX` và `FORCE INDEX` để kiểm soát kế hoạch trong phép thử.

1. Chạy `EXPLAIN ANALYZE` năm lần cho từng phương án và lấy trung vị thời gian thực thi.
2. Kiểm tra cách MySQL đọc dữ liệu và số dòng đi qua bước truy cập bảng hoặc chỉ mục.
3. Chạy riêng câu `SELECT` để so sánh các nhóm, số lượng, tổng hoặc trung bình tương ứng.
4. Tính **mức giảm (%) = (thời gian trước − thời gian sau) / thời gian trước × 100**.

### 6.2. Hai chỉ mục bao phủ

| Mã | Tên chỉ mục | Thứ tự cột | Truy vấn sử dụng |
|:---:|:---|:---|:---|
| A | `idx_bench_account_created_status_amount` | `account_id`, `created_at`, `status`, `amount` | Q1, Q3, Q4, Q8, Q10 |
| B | `idx_bench_category_created_status_amount` | `category_id`, `created_at`, `status`, `amount` | Q2, Q5, Q6, Q7, Q9 |

Cột đầu tiên phù hợp với điều kiện lọc theo tài khoản hoặc danh mục. Những cột còn lại chứa thời điểm, trạng thái và giá trị cần tổng hợp. Vì các cột truy vấn cần đều có trong chỉ mục, MySQL có thể đọc trực tiếp từ chỉ mục. Nhóm dùng hai chỉ mục chung cho mười câu SQL.

### 6.3. Kết quả EXPLAIN ANALYZE và thời gian thực thi

Trước tối ưu, kế hoạch `Table scan` đọc khoảng 1.000.000 dòng mỗi truy vấn. Sau tối ưu, kế hoạch `Covering index range scan` đọc phạm vi nhỏ hơn. Cột **Dòng sau** là số dòng tại bước quét chỉ mục, có thể lớn hơn số dòng kết quả sau khi nhóm.

Các truy vấn Q3–Q6, Q8 và Q10 lọc từ ngày 01 đến hết ngày 12/01/2024. Q7 và Q9 dùng khoảng ngắn hơn trong cùng tháng.

| Mã | Điều kiện và phép tính | Chỉ mục | Dòng sau | Trước (ms) | Sau (ms) | Giảm | Dữ liệu |
| :---: | :--- | :---: | ---: | ---: | ---: | ---: | :---: |
| Q1 | Tài khoản 120000–140000, cả năm 2024, nhóm trạng thái | A | 20.001 | 357 | 16,2 | 95,46% | Khớp |
| Q2 | Danh mục 120, cả năm 2024, nhóm trạng thái | B | 1.000 | 371 | 0,915 | 99,75% | Khớp |
| Q3 | Tài khoản 120000, nhóm trạng thái | A | 1 | 350 | 0,0809 | 99,977% | Khớp |
| Q4 | Tài khoản 210000–229999, nhóm trạng thái | A | 20.000 | 353 | 16,5 | 95,326% | Khớp |
| Q5 | Danh mục 120, đếm và tính tổng | B | 1.000 | 278 | 0,510 | 99,817% | Khớp |
| Q6 | Danh mục 110–119, nhóm theo danh mục | B | 10.000 | 304 | 5,13 | 98,313% | Khớp |
| Q7 | Danh mục 100, từ 01 đến hết 04/01, nhóm trạng thái | B | 346 | 340 | 0,361 | 99,894% | Khớp |
| Q8 | Tài khoản 400000–409999, trung bình theo trạng thái | A | 10.000 | 360 | 7,97 | 97,786% | Khớp |
| Q9 | Danh mục 999, từ 05 đến hết 09/01, nhóm trạng thái | B | 432 | 343 | 0,434 | 99,873% | Khớp |
| Q10 | Tài khoản 500000–509999, trạng thái 2 | A | 10.000 | 507 | 4,05 | 99,201% | Khớp |

### 6.4. Kiểm tra tính đúng và giải thích kết quả

- **Q1** trả về cùng năm nhóm trạng thái, số lượng và tổng tiền khớp nhau. Thời gian giảm từ 357 xuống 16,2 ms, tương đương nhanh hơn khoảng 22 lần.
- **Q3** lọc đúng một tài khoản và chỉ đọc một dòng qua chỉ mục. Đây là trường hợp có mức giảm thời gian lớn nhất trong bộ thử.
- **Q4** vẫn đọc 20.000 dòng do điều kiện bao gồm một dải tài khoản rộng. Mức giảm 95,326% thấp nhất trong mười truy vấn, dù thời gian đã giảm hơn 336 ms.
- **Q2 và Q5** cùng lọc danh mục 120 nhưng khác khoảng thời gian và cách nhóm. Q2 trả về nhóm `status=0` với tổng `496200.00`. Q5 trả về 1.000 dòng và tổng `496200.00` ở cả hai phương án.
- **Q6–Q10** giữ nguyên kết quả tổng hợp theo từng điều kiện. Riêng Q8, nhóm so sánh cả số lượng và giá trị trung bình của từng nhóm trạng thái.

**Kết quả kiểm tra dữ liệu đạt 10/10.** Hiệu quả phụ thuộc vào số dòng thỏa điều kiện lọc. Các mức giảm trên áp dụng cho bộ dữ liệu và kế hoạch đã đo trong lab.

[Q1](../week3/evidence/query-benchmark.txt) · [Q2](evidence/quytchin-q2-benchmark-2026-12-29.md) · [Q3–Q10](evidence/quytchin-q3-q10-benchmark-2026-12-30.md) · [Bảng đối chiếu đầy đủ](query-inventory.md)

## 7. Kết quả kiểm thử tải Sysbench

### 7.1. Kịch bản kiểm thử

| Kịch bản | Cách thực hiện | Kết quả |
|:---|:---|:---|
| Kiểm tra tính nhất quán của Q5 | 4 tiến trình, mỗi tiến trình chạy Q5 đã tối ưu 5 lần | 20/20 lượt cùng trả về `COUNT(*)=1000` và `SUM(amount)=496200.00` |
| Kiểm tra công cụ | Sysbench chạy `oltp_read_only` trong 60 giây trên bảng `sbtest1` gồm 10.000 dòng | Xác nhận công cụ hoạt động trên EC2 |
| Đo tải trên dữ liệu chính | Sysbench 1.1.0, 4 luồng đọc trong 180 giây trên `bench_records` | Hoàn thành 462.431 lượt đọc, không có lỗi được bỏ qua hoặc lần kết nối lại |

Chiến sử dụng kịch bản Lua để mỗi lượt chọn ngẫu nhiên một `category_id` từ 1 đến 999, sau đó thực hiện một câu `SELECT` tính số dòng và tổng `amount`. Script kiểm tra bảng có đủ một triệu dòng trước khi bắt đầu. Mỗi lượt chỉ đọc danh mục được chọn.

### 7.2. Kết quả trên bảng một triệu dòng

| Chỉ số | Giá trị | Ý nghĩa |
|:---|---:|:---|
| Thời gian thực tế | 180,0025 giây | Khoảng thời gian Sysbench ghi nhận |
| Tổng truy vấn đọc | 462.431 | Mỗi sự kiện thực hiện một truy vấn |
| Truy vấn ghi | 0 | Kịch bản chỉ đọc dữ liệu |
| Thông lượng | 2.569,03 truy vấn/giây | Số truy vấn xử lý trung bình mỗi giây |
| Độ trễ trung bình | 1,56 ms | Thời gian trung bình mỗi sự kiện |
| Phân vị 95 | 1,64 ms | Khoảng 95% sự kiện hoàn thành trong mức thời gian này |
| Lỗi được bỏ qua / kết nối lại | 0 / 0 | Sysbench không ghi nhận hai loại sự cố này |

### 7.3. Đối chiếu tải với CPU của RDS

Trong cửa sổ chạy lệnh từ 07:08:41 đến 07:11:42 UTC, Khánh và Chiến đối chiếu được hai phút đầy đủ trên CloudWatch. CPU trung bình tăng từ **57,14% lúc 07:09** lên **99,35% lúc 07:10**. CPU gần đạt giới hạn trong một phút dù độ trễ trung bình của cả lượt chạy vẫn thấp.

Kết quả phản ánh tải đọc bốn luồng trong ba phút. Nhóm chưa đánh giá tải ghi, tải hỗn hợp hoặc khả năng duy trì thông lượng trong nhiều giờ. Hai kịch bản Sysbench sử dụng bảng và câu SQL khác nhau nên không thể dùng tỷ lệ thông lượng giữa chúng để tính hiệu quả của chỉ mục.

[Thử tải Q5](evidence/quytchin-concurrent-load-2026-12-30.md) · [Kịch bản Lua](rds/read-million.lua) · [Lệnh chạy](rds/run-million.sh) · [Ảnh Sysbench](evidence/sysbench-million-2027-01-01.jpg) · [Kết quả và CPU](evidence/sysbench-million.md)

## 8. Bảo mật, CloudWatch và tự động hóa

### 8.1. Bảo mật và giới hạn Learner Lab

| Hạng mục | Kết quả kiểm tra |
|:---|:---|
| Phạm vi mạng | RDS đặt trong mạng riêng. Quy tắc inbound TCP 3306 chỉ nhận nguồn từ security group của EC2 chạy thử tải. |
| Mã hóa đường truyền | RDS bật `require_secure_transport=ON`. Nhóm kiểm tra `Ssl_cipher` trên phiên MySQL để xác nhận kết nối thực tế. |
| Quyền vận hành | EC2 sử dụng `LabInstanceProfile` được cấp sẵn. Nhóm gửi lệnh qua AWS Systems Manager. |
| Enhanced Monitoring | Đã tắt theo yêu cầu đề tài. |
| Performance Insights | Cấu hình RDS trong Learner Lab không hỗ trợ. Nhóm sử dụng slow query log, EXPLAIN ANALYZE và chỉ số CloudWatch để phân tích. |

### 8.2. Gắn nhãn tài nguyên AWS (Project và Owner)

Nhóm dùng nhãn `Project` để nhận diện tài nguyên của đề tài và nhãn `Owner` để xác định nhóm phụ trách. Các tài nguyên trong bảng cùng dùng giá trị `Project=mysql-query-performance-optimization`.

| Tài nguyên | Giá trị Owner | Minh chứng |
|:---|:---|:---|
| EC2 · `i-0dc324b919a49930a` | `student-team` | [Ảnh nhãn EC2](../week2/evidence/17-ec2-tags.png) |
| RDS · `database-1` | `student-team` | [Ảnh nhãn RDS](../week2/evidence/17-rds-tags.png) |
| CloudFormation · Stack giám sát | `student-team` | [Kết quả kiểm tra stack](evidence/khanh-cloudwatch-2026-12-29.md) |
| CloudWatch Dashboard | `student-team` | [Kết quả kiểm tra dashboard](evidence/aws-verification-2027-01-01.md) |
| CloudWatch Logs · Nhóm log truy vấn chậm | `student-team` | [Kết quả kiểm tra log group](evidence/aws-verification-2027-01-01.md) |
| CloudWatch Alarm · `mysql-week4-db1-cpu` | `Khanh-Chien` | [Cấu hình cảnh báo](monitoring/rds-cpu.json) |

Nhóm đã xác nhận cả hai nhãn trên năm tài nguyên đầu qua ảnh AWS và kết quả kiểm tra. Riêng cảnh báo CPU, tệp JSON khai báo đủ hai nhãn nhưng chưa có kết quả truy xuất nhãn trực tiếp từ AWS.

### 8.3. Giám sát và cảnh báo

Khánh dùng dashboard để theo dõi CPU, số kết nối, độ trễ đọc/ghi và sự kiện truy vấn chậm. Nhóm đối chiếu các thời điểm tăng tải với log để xác định truy vấn đã chạy trong khoảng thời gian đó.

| Thuộc tính cảnh báo | Giá trị |
|:---|:---|
| Tên | `mysql-week4-db1-cpu` |
| Dịch vụ và chỉ số | `AWS/RDS`, `CPUUtilization` của `database-1` |
| Điều kiện | CPU trung bình từ 80% trở lên trong 3 chu kỳ liên tiếp, mỗi chu kỳ 60 giây |
| Khi thiếu dữ liệu | `notBreaching`, coi điểm thiếu là không vượt ngưỡng |
| Kết quả quan sát | Có một phút vượt ngưỡng. Dữ liệu này chưa đủ để xác nhận cảnh báo chuyển sang `ALARM`. |

### 8.4. Phần đã tự động hóa

| Thành phần | Cách nhóm sử dụng |
|:---|:---|
| [CloudFormation](../week3/cloudformation/monitoring-dashboard.yaml) | Triển khai dashboard bằng mẫu cấu hình có thể sử dụng lại |
| [Cấu hình cảnh báo JSON](monitoring/rds-cpu.json) | Lưu riêng tên, chỉ số, ngưỡng, chu kỳ đánh giá và nhãn của cảnh báo CPU |
| [Đo Q3–Q10](rds/benchmark-q3-q10.sh) | Thực hiện các lượt đo và đối chiếu kết quả hai phương án |
| [Chạy truy vấn đồng thời](rds/slowlog-sql.sh) | Mở 10 kết nối và gắn mã nhận diện cho từng câu SQL |
| [Lọc sự kiện CloudWatch](rds/slowlog-filter.sh) | Trích mã truy vấn, thời gian và số dòng đã xét để so sánh với lệnh trên EC2 |

## 9. Tối ưu chi phí và dọn dẹp tài nguyên

### 9.1. Đối soát bốn tuần

Khánh tổng hợp chi phí toàn tài khoản Learner Lab theo ngày UTC trong Cost Explorer. Khoảng thời gian tính phí bám theo kỳ báo cáo trên FIT, do đó tuần 4 tính từ 26/12, còn nhật ký làm việc bắt đầu ngày 27/12. Dữ liệu chưa lọc riêng theo nhãn dự án.

| Tuần | Kỳ đối soát | Sử dụng (USD) | Tín dụng (USD) |
| :--- | :---: | ---: | ---: |
| 1 | 04–11/12 | 0,0007212000 | −0,0007212000 |
| 2 | 12–18/12 | 0,4955247222 | −0,4955247269 |
| 3 | 19–25/12 | 0,9545283661 | −0,9545286447 |
| 4 | 26/12–31/12 | 1,2011757178 | −1,2011774212 |
| **Tổng ghi nhận** | **04/12/2026–31/12/2026** | **2,6519500061** | **−2,6519519928** |

Tại thời điểm đối soát (07:23:47 UTC ngày 01/01/2027), AWS Cost Explorer cung cấp số liệu ước tính đến hết ngày 31/12/2026. Chi phí sử dụng khoảng **2,65 USD**, sau khi trừ tín dụng còn **0,00 USD** khi làm tròn đến cent. Các lượt chạy ngày 01/01 chưa có trong dữ liệu AWS công bố trước khi nhóm nộp báo cáo nên không được tính vào tổng trên.

Console Home từng hiển thị 2,40 USD, trong khi Cost Explorer ghi nhận khoảng 2,65 USD cho tháng 12. Nhóm dùng Cost Explorer vì có thể xác định kỳ tính và tách riêng phần sử dụng với tín dụng. Ảnh của Console Home chưa đủ thông tin để xác định nguyên nhân toàn bộ chênh lệch.

### 9.2. Trạng thái sau kiểm thử

| Tài nguyên | Biện pháp kiểm soát chi phí | Trạng thái ghi nhận |
|:---|:---|:---|
| EC2 | Dừng máy khách sau khi thu thập kết quả | `stopped` |
| RDS MySQL | Dừng phiên bản cơ sở dữ liệu, giữ bộ dữ liệu cho demo | `stopped` |
| CloudWatch Logs | Đặt thời gian lưu để giới hạn lượng log tích lũy | 30 ngày |
| Dữ liệu và cấu hình | Giữ dữ liệu, dashboard và mã nguồn để kiểm tra lại | Chưa xóa toàn bộ tài nguyên |

Nhóm xác nhận cả EC2 và RDS đã dừng lúc **07:39:18 UTC ngày 01/01/2027**, sau lần kiểm tra 10 truy vấn trong slow query log. Đây là trạng thái tại thời điểm kết thúc phiên đo. Dung lượng lưu trữ vẫn được giữ lại.

[Ảnh Cost Explorer](evidence/cost-weeks-2027-01-01.jpg) · [Đối soát chi phí](evidence/monitoring-cost.md) · [Ảnh trạng thái dừng](evidence/slowlog-stop-2027-01-01.jpg)

## 10. Tổng kết mức độ hoàn thành toàn bộ đề tài

### 10.1. Sản phẩm qua bốn tuần

| Tuần | Phần việc của Khánh | Phần việc của Chiến | Kết quả chung |
|:---:|:---|:---|:---|
| 1 | Thiết kế kiến trúc, chuẩn bị hạ tầng và nhãn tài nguyên | Phân tích bài toán dữ liệu, xác định hướng đo SQL | Hoàn thành 5/5 hạng mục nền tảng |
| 2 | Kết nối EC2 với RDS riêng, kiểm tra nhóm bảo mật và CloudWatch Logs | Nạp một triệu dòng, kiểm tra slow query log và đo truy vấn khi chưa có chỉ mục | Có hệ thống chạy trên AWS và số liệu ban đầu |
| 3 | Kiểm tra TLS, triển khai dashboard bằng CloudFormation | Tạo chỉ mục theo tài khoản, đo Q1 và đối chiếu năm nhóm kết quả | Q1 giảm từ 357 xuống 16,2 ms |
| 4 | Kiểm thử tích hợp, rà giám sát, cảnh báo, chi phí và trạng thái tài nguyên | Đánh giá đủ 10 truy vấn, kiểm tra tính đúng, thử tải và đối chiếu log | Có bảng đo hoàn chỉnh, kết quả Sysbench và 10 sự kiện truy vấn chậm |

### 10.2. Đối chiếu sản phẩm với yêu cầu đề tài

| Sản phẩm theo đề bài | Kết quả bàn giao |
|:---|:---|
| RDS MySQL có ít nhất một triệu dòng | Bảng `query_perf.bench_records` có đúng 1.000.000 dòng |
| Phân tích truy vấn chậm | Có mã, thời gian thực thi và số dòng đã xét của 10 truy vấn trong CloudWatch Logs |
| Tối ưu ít nhất 10 truy vấn | Hai chỉ mục bao phủ, 10 cặp kế hoạch và thời gian trước/sau, dữ liệu trả về khớp 10/10 |
| Kịch bản tải có thể chạy lại | Có script Bash, Lua, cấu hình Sysbench và kết quả trên bảng chính |
| Mã nguồn, kiến trúc và minh chứng | Kho GitHub lưu mã theo tuần, sơ đồ, mẫu CloudFormation, đầu ra lệnh và ảnh AWS |

## 11. Danh mục minh chứng, GitHub và video demo

**[Mở video trình diễn trên Google Drive · 06:31](https://drive.google.com/file/d/11pPldArH_2yvWLQnyPxlfQ0tiaG-5c9i/view?usp=drive_link)**

| Nội dung cần kiểm tra | Tài liệu và minh chứng |
|:---|:---|
| Kiến trúc và tích hợp | [Sơ đồ AWS](architecture.md) · [Kết quả kiểm thử tích hợp](evidence/khanh-aws-integration-final-2026-12-30.md) |
| TLS, dữ liệu và log | [Đầu ra kiểm tra MySQL](evidence/quytchin-sql-tls-rowcount-slowlog-2026-12-30.md) · [Ảnh SSM](evidence/slowlog-detail-2027-01-01.jpg) |
| Tối ưu SQL | [Bảng Q1–Q10](query-inventory.md) · [SQL tạo chỉ mục theo danh mục](rds/02-category-date-index.sql) |
| Slow query log | [Ảnh 10 sự kiện](evidence/slowlog-events-2027-01-01.jpg) · [Thời gian từng câu](evidence/slowlog-q1-q10.md) |
| Thử tải | [Ảnh chạy trên một triệu dòng](evidence/sysbench-million-2027-01-01.jpg) · [Thông lượng, độ trễ và CPU](evidence/sysbench-million.md) |
| CloudWatch | [Dashboard và cấu hình](evidence/khanh-cloudwatch-2026-12-29.md) · [Ảnh cảnh báo CPU](evidence/cloudwatch-cpu-alarm-2027-01-01.jpg) |
| Chi phí và tài nguyên | [Chi phí bốn tuần](evidence/cost-weeks-2027-01-01.jpg) · [EC2 và RDS đã dừng](evidence/slowlog-stop-2027-01-01.jpg) |
| Tiến độ của thành viên | [Worklog theo ngày](worklog.md) · [Kho mã nguồn GitHub](https://github.com/itsqkhanh06/mysql-query-performance-optimization) |

## 12. Khai báo hỗ trợ AI

Trong tuần 4, nhóm sử dụng ChatGPT và Codex (GPT-6) để tham khảo cách tổ chức kiểm thử trên AWS Learner Lab, lựa chọn chỉ mục và đọc kết quả `EXPLAIN ANALYZE`. AI hỗ trợ viết và kiểm tra mã SQL, Bash và Lua, gửi lệnh thử tải qua Systems Manager, cấu hình cảnh báo CPU trên CloudWatch và tổng hợp minh chứng.

Khánh kiểm tra kết nối từ EC2 đến RDS, đối chiếu các chỉ số CPU với thời điểm chạy tải, rà soát chi phí và xác nhận trạng thái tài nguyên sau kiểm thử. Chiến chạy lại các truy vấn trên bảng một triệu dòng, so sánh thời gian thực thi và kiểm tra dữ liệu trả về trước và sau khi dùng chỉ mục.

Nhóm đối chiếu kết quả đo riêng từng truy vấn với nhật ký chạy đồng thời và báo cáo Sysbench. Khi tổng hợp số liệu, nhóm dùng thời gian trung vị của từng truy vấn để đánh giá hiệu quả của chỉ mục, dùng CloudWatch Logs để xác nhận đủ 10 truy vấn chậm và dùng Sysbench để đánh giá khả năng xử lý tải đọc.

## 13. Kết luận

Trên bảng một triệu dòng, hai chỉ mục bao phủ đã giúp cả mười truy vấn giảm thời gian thực thi và giữ nguyên kết quả. Q3 chỉ đọc một dòng qua chỉ mục, trong khi Q4 vẫn phải đọc 20.000 dòng. Sự khác biệt này cho thấy khi đánh giá một chỉ mục, nhóm cần xem cả số dòng thực tế MySQL đọc và thời gian chạy.

Khi chạy đồng thời, nhóm tìm thấy đủ 10 truy vấn trong CloudWatch Logs. Với tải đọc bốn luồng, hệ thống đạt trung bình 2.569,03 truy vấn/giây nhưng CPU có một phút lên tới 99,35%. Nếu tăng số người dùng đồng thời, nhóm cần đo thêm độ trễ và CPU trong khoảng thời gian dài hơn trước khi kết luận về khả năng chịu tải.

Nhóm đã lưu mã nguồn, sơ đồ kiến trúc, kết quả đo và minh chứng AWS để có thể chạy lại các phép thử. Hai tài nguyên tính toán đã dừng sau phiên kiểm thử.
