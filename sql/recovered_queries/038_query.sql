-- Recovered SQL statement 38
-- Original execution order preserved.

SELECT DISTINCT PostTypeId
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
ORDER BY PostTypeId;
