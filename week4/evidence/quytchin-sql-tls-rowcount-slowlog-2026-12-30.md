# SQL, TLS và slow-query log — 30/12/2026

**Người thực hiện:** Trần Quyết Chiến  
**Môi trường:** AWS Academy Learner Lab, `us-east-1`, RDS `database-1`  
**Mục đích:** xác nhận dữ liệu và đường log trong phiên tích hợp. Probe sleep là kiểm tra log, không phải mẫu benchmark.

## Kết quả truy vấn

Kết nối từ EC2 tới RDS thành công với TLS. MariaDB client 10.5.29 trên EC2 không hỗ trợ tùy chọn `--ssl-mode=VERIFY_IDENTITY`; kết nối được xác minh bằng CA bundle của RDS và `--ssl-verify-server-cert`.

```text
SELECT @@hostname, @@version;
@@version = 8.4.13

SHOW STATUS LIKE 'Ssl_cipher';
Ssl_cipher = TLS_AES_256_GCM_SHA384

SELECT COUNT(*) AS row_count FROM query_perf.bench_records;
row_count = 1000000
```

## Slow-query log

```text
log_output       = FILE
long_query_time  = 1.000000
slow_query_log   = ON
Slow_queries     = 1   (trước probe)
```

Sau đó chạy probe chẩn đoán `SELECT SLEEP(1.2) AS slow_log_probe;`. CloudWatch log group `/aws/rds/instance/database-1/slowquery` nhận event của probe và truy vấn đếm dòng:

| Câu lệnh | Query_time trong log | Vai trò |
|---|---:|---|
| `SELECT SLEEP(1.2) AS slow_log_probe` | 1.203179 s | Probe xác nhận đường slow log → CloudWatch |
| `SELECT COUNT(*) AS row_count FROM query_perf.bench_records` | 1.014592 s | Kiểm tra số dòng |

Probe này chỉ xác nhận log được chuyển tới CloudWatch; không tính vào bộ 10 truy vấn benchmark.
