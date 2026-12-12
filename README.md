# Placement Tracker Database (SQL)

A relational database that tracks campus placement applications.

**Tables:** companies, jobs, applications, rounds (with primary keys, foreign keys, CHECK constraints and indexes)
**SQL concepts used:** JOINs, LEFT JOIN, GROUP BY, HAVING, aggregate functions, subqueries, views, UPDATE, DELETE

## How to run
Works in SQLite, and with small changes in MySQL and PostgreSQL.
1. Run `schema.sql` to create the tables
2. Run `data.sql` to load the sample data
3. Run `queries.sql` to see the results
