-- Recovered SQL statement 18
-- Original execution order preserved.

SELECT
    filename,
    COUNT(*) AS total_records
FROM read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet',
    filename = true
)
GROUP BY filename
ORDER BY filename;
