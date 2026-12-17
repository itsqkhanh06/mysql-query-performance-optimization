-- Read-only checks for the effective MySQL slow-query configuration.
SHOW GLOBAL VARIABLES
WHERE Variable_name IN ('slow_query_log', 'long_query_time', 'log_output');

SHOW GLOBAL STATUS LIKE 'Slow_queries';
