# Sysbench throughput benchmark — 2027-01-01

## Kết quả

Đã chạy workload `oltp_read_only` bằng Sysbench 1.1.0 trên EC2 qua AWS Systems Manager. Lần cài ban đầu từ repository mặc định không có package `sysbench`; sau đó build source từ GitHub `akopytov/sysbench` và cài đồng bộ binary cùng Lua scripts phiên bản 1.1.0. Lượt đầu tiên với binary/Lua không đồng bộ gặp lỗi `sb_rand`/`check_reconnect`, nên không dùng kết quả đó. Lượt benchmark sạch sau khi đồng bộ hoàn tất:

| Chỉ số | Kết quả |
|---|---:|
| Workload | `oltp_read_only`, 4 threads, 60 giây |
| Rows prepared | 10.000 |
| Transactions / events | 27.734 |
| Throughput | 462,17 TPS |
| Queries | 443.744 |
| Query throughput | 7.394,75 QPS |
| Latency min / avg / max | 6,27 / 8,65 / 184,50 ms |
| Latency p95 | 10,46 ms |
| Ignored errors / reconnects | 0 / 0 |

## Môi trường và xác minh

- Region: `us-east-1`, account `637423272984`.
- EC2 benchmark client: `i-0dc324b919a49930a` (`t3.micro`, Amazon Linux 2023), được gọi qua SSM.
- RDS: `database-1`, MySQL 8.4.13, database `query_perf`.
- Kết nối yêu cầu TLS. Xác minh sau run: `require_secure_transport=1`, cipher `TLS_AES_256_GCM_SHA384`.
- Bảng tạm `sbtest1` đã được cleanup; truy vấn `information_schema` trả count 0.
- EC2 đã xác nhận `stopped`. CloudShell xác nhận RDS `stopped` lúc `2027-01-01T06:57:38Z`.

## Transcript CLI đã kiểm tra

```text
GitHub source: akopytov/sysbench, release/version 1.1.0
Build/install: cd /tmp/sysbench-latest && sudo make install
Installed binary: /usr/local/bin/sysbench
Installed Lua scripts: /usr/local/share/sysbench
Version check: sysbench 1.1.0

Workload: oltp_read_only prepare
Tables: 1; table size: 10000 rows
Workload: oltp_read_only run --time=60 --report-interval=10 --percentile=95
Threads: 4
Transactions: 27734
Throughput: 462.1718 per second
Queries: 443744
Queries per second: 7394.75
Elapsed: 60.0080 seconds
Latency: min 6.27 ms, avg 8.65 ms, max 184.50 ms, 95th percentile 10.46 ms
Ignored errors: 0
Reconnects: 0

Verification: require_secure_transport=1
TLS cipher: TLS_AES_256_GCM_SHA384
Cleanup verification: query_perf.sbtest1 count=0
SSM command status: Success
AWS final status check: EC2 stopped; RDS stopped at 2027-01-01T06:57:38Z
```

## Lý do lần đầu thất bại

Amazon Linux 2023 không có package trong repository mặc định. Sau khi lấy source GitHub, binary Sysbench 1.1.0 ban đầu vẫn dùng Lua scripts cũ trong `/usr/local/share/sysbench`; cài đặt từ source bằng `make install` đồng bộ cả hai thành phần và xử lý lỗi tương thích. Chỉ lượt chạy 60 giây sạch ở trên được tính là benchmark.
