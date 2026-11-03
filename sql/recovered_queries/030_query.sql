-- Recovered SQL statement 30
-- Original execution order preserved.

SELECT DISTINCT LinkTypeId
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/postlinks.parquet'
)
ORDER BY LinkTypeId;
