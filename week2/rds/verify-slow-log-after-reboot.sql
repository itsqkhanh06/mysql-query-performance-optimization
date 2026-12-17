-- Run after the approved RDS reboot.
-- Read-only checks, followed by a deliberate 1.5-second query to exercise slow-query logging.
SHOW GLOBAL VARIABLES
WHERE Variable_name IN ('slow_query_log', 'long_query_time', 'log_output');

SHOW GLOBAL STATUS LIKE 'Slow_queries';

SELECT SLEEP(1.5) AS slow_log_probe;

SHOW GLOBAL STATUS LIKE 'Slow_queries';
