#!/usr/bin/env bash
# Run on the EC2 client with read-million.lua alongside this file.
set -euo pipefail
umask 077
script_dir=$(cd -- "$(dirname -- "$0")" && pwd)
cd /home/ec2-user
n=$(mysql --defaults-file=.my.cnf -BN query_perf -e 'SELECT COUNT(*) FROM bench_records')
echo "rows=$n"
[[ "$n" == 1000000 ]] || exit 1
d=$(mktemp -d)
trap 'rm -f "$d/client"; rmdir "$d"' EXIT
sed -n -E 's/^(user|password|host|port)=/mysql-\1=/p' .my.cnf > "$d/client"
/usr/local/bin/sysbench --config-file="$d/client" --db-driver=mysql \
  --mysql-db=query_perf --mysql-ssl=on \
  --mysql-ssl-ca=/home/ec2-user/rds-us-east-1-ca-bundle.pem \
  --threads=4 --time=180 --report-interval=30 "$script_dir/read-million.lua" run
