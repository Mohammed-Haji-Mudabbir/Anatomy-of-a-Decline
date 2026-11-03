-- Recovered SQL statement 62
-- Original execution order preserved.

SELECT
    EPOCH(ClosedDate) AS epoch_value,
    COUNT(*) AS record_count
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
  AND OwnerUserId = 0
  AND ClosedDate = TIMESTAMPTZ '1970-01-01 05:30:00+05:30'
GROUP BY EPOCH(ClosedDate);
