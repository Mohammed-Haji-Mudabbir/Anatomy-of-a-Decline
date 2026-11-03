-- Recovered SQL statement 72
-- Original execution order preserved.

SELECT
    YEAR(CreationDate) AS creation_year,
    COUNT(*) AS closed_within_30_days,
    ROUND(
        MEDIAN(EPOCH(ClosedDate - CreationDate) / 86400), 2
    ) AS median_days_to_close,
    ROUND(
        AVG(EPOCH(ClosedDate - CreationDate) / 86400), 2
    ) AS avg_days_to_close
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
  AND EPOCH(ClosedDate) <> 0
  AND EPOCH(ClosedDate - CreationDate) / 86400 <= 30
GROUP BY YEAR(CreationDate)
ORDER BY creation_year;
