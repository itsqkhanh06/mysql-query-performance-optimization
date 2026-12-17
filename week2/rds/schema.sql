CREATE DATABASE IF NOT EXISTS query_perf;
USE query_perf;

CREATE TABLE IF NOT EXISTS bench_records (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    account_id INT UNSIGNED NOT NULL,
    category_id SMALLINT UNSIGNED NOT NULL,
    created_at DATETIME NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    status TINYINT UNSIGNED NOT NULL,
    payload VARCHAR(120) NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB;

DROP PROCEDURE IF EXISTS load_bench_records;
DELIMITER //
CREATE PROCEDURE load_bench_records()
BEGIN
    DECLARE batch_start INT DEFAULT 0;
    WHILE batch_start < 1000000 DO
        INSERT INTO bench_records (account_id, category_id, created_at, amount, status, payload)
        WITH RECURSIVE seq AS (
            SELECT 1 AS n
            UNION ALL
            SELECT n + 1 FROM seq WHERE n < 1000
        )
        SELECT batch_start + n,
               MOD(batch_start + n, 1000),
               TIMESTAMP('2024-01-01 00:00:00') + INTERVAL MOD(batch_start + n, 63072000) SECOND,
               MOD(batch_start + n, 100000) / 100,
               MOD(batch_start + n, 5),
               CONCAT('sample-', MOD(batch_start + n, 10000))
        FROM seq;
        SET batch_start = batch_start + 1000;
    END WHILE;
END//
DELIMITER ;

CALL load_bench_records();
DROP PROCEDURE load_bench_records;

SELECT COUNT(*) AS row_count FROM bench_records;
