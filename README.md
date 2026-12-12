# postgresql-task-8-table-partitioning
Date-based table partitioning and partition pruning using PostgreSQL with EXPLAIN ANALYZE.

PostgreSQL Task 8 – Date-Based Table Partitioning

Objective

To partition a large PostgreSQL table based on dates and demonstrate partition pruning using EXPLAIN ANALYZE.

Concepts Covered

- Table Partitioning
- Range Partitioning
- Monthly Partitions
- Partition Pruning
- EXPLAIN ANALYZE
- Query Execution Plans

Project Description

Created a large "orders" table partitioned by date using PostgreSQL RANGE partitioning.

Three monthly partitions were created:

- orders_jan2026
- orders_feb2026
- orders_mar2026

Inserted 1,000,006 records and verified their distribution across the partitions.

Partition Pruning

Partition pruning allows PostgreSQL to skip partitions that do not match the query's date conditions.

When querying February records, PostgreSQL scanned only the "orders_feb2026" partition.

Performance Results

Query| Execution Time
February date-range query| 35.132 ms
Query without date filter| 125.214 ms
Single-date query| 28.956 ms

Execution times are observed results from the test environment and may vary.

Verification

- Total records: 1,000,006
- Monthly partitions: 3
- Partition pruning: Successfully verified
- EXPLAIN ANALYZE: Successfully executed

Technologies Used

- PostgreSQL
- pgAdmin 4
- SQL

Conclusion

Successfully implemented date-based table partitioning in PostgreSQL and demonstrated partition pruning using EXPLAIN ANALYZE. PostgreSQL scanned only the relevant partition when date filters were applied.



