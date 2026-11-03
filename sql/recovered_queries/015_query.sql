-- Recovered SQL statement 15
-- Original execution order preserved.

SELECT
    PostTypeId,
    COUNT(*) AS total_records
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
GROUP BY PostTypeId
ORDER BY PostTypeId;
