-- Recovered SQL statement 61
-- Original execution order preserved.

SELECT
    ClosedDate,
    COUNT(*) AS record_count
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
  AND OwnerUserId = 0
GROUP BY ClosedDate
ORDER BY record_count DESC
LIMIT 10;
