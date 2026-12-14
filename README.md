# SQL for data engineering interviews

15 runnable interview problems on synthetic order data and ingestion audit tables. Focus: business SQL, pipeline validation and production troubleshooting. Uses SQLite 3.38+ (Python 3.11+ recommended). No paid database required.

Read [the questions](questions.md) and attempt each before checking `solutions/`.

```bash
python3 run_query.py 7
python3 -m unittest discover -s tests -v
```

The test suite verifies all 15 solutions against explicit expected results. SQL dialect: SQLite; adapt `unixepoch`, date arithmetic, LIMIT/TOP and other dialect-specific syntax for PostgreSQL, SQL Server, Snowflake or Databricks. The moving average covers three observed daily rows, not a calendar window with missing days filled in. Source reconciliation includes missing and unexpected batches, but count/total checks do not prove row-level equality.

## Topics
Joins and anti-joins; aggregation and HAVING; CASE and COALESCE; DENSE_RANK and ROW_NUMBER; LAG; running totals; deduplication; late events; INTERSECT; full reconciliation; moving averages. All data is fictional.
