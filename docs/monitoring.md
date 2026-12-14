# Database Monitoring – RetailOps DBA Platform

## 1. Overview
Database monitoring is performed to observe MySQL server activity, connection status, query performance, and database storage usage.

## 2. Monitoring Tools
- MySQL 8.4
- Docker
- phpMyAdmin
- MySQL Performance Monitoring Commands

## 3. Server Monitoring

The following MySQL commands were used:

```sql
SHOW GLOBAL STATUS
WHERE Variable_name IN (
    'Uptime',
    'Threads_connected',
    'Threads_running',
    'Queries',
    'Slow_queries',
    'Connections'
);
```

Results:
- Active connections: 2
- Running threads: 2
- Slow queries before testing: 0

## 4. Process Monitoring

Command:

```sql
SHOW FULL PROCESSLIST;
```

The command was used to inspect active MySQL connections and running queries.

## 5. Database Storage Monitoring

Database storage was inspected using INFORMATION_SCHEMA.TABLES.

Results:
- Total database size: 16.84 MB
- Data size: 8.89 MB
- Index size: 7.95 MB

## 6. Slow Query Log Configuration

Slow Query Log was enabled to identify queries that take longer than the configured threshold.

Configuration:

```sql
SET PERSIST slow_query_log = ON;
SET PERSIST long_query_time = 1;
```

## 7. Slow Query Testing

Test query:

```sql
SELECT SLEEP(2);
```

Result:
- Query execution time: approximately 2 seconds.
- Slow query counter increased to 1.
- Query successfully recorded in the MySQL slow query log.

Log file:

`/var/lib/mysql/07d34b096c0c-slow.log`

## 8. Conclusion

Database monitoring was successfully implemented to observe server activity, connection status, storage utilization, and slow query performance. Slow Query Log was also configured persistently to support ongoing database performance monitoring.