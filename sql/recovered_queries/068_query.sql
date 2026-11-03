-- Recovered SQL statement 68
-- Original execution order preserved.

SELECT
    ROUND(AVG(EPOCH(ClosedDate - CreationDate) / 86400), 2)
        AS avg_days_to_close,
    ROUND(MEDIAN(EPOCH(ClosedDate - CreationDate) / 86400), 2)
        AS median_days_to_close,
    ROUND(MIN(EPOCH(ClosedDate - CreationDate) / 86400), 2)
        AS minimum_days_to_close,
    ROUND(MAX(EPOCH(ClosedDate - CreationDate) / 86400), 2)
        AS maximum_days_to_close
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
  AND EPOCH(ClosedDate) <> 0;
