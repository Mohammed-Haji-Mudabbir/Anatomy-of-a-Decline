-- Recovered SQL statement 73
-- Original execution order preserved.

SELECT
    YEAR(CreationDate) AS creation_year,
    COUNT(*) AS total_recorded_closures,
    COUNT(*) FILTER (
        WHERE EPOCH(ClosedDate - CreationDate) / 86400 <= 30
    ) AS closures_within_30_days,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE EPOCH(ClosedDate - CreationDate) / 86400 <= 30
        ) / COUNT(*), 2
    ) AS percentage_within_30_days
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
  AND EPOCH(ClosedDate) <> 0
GROUP BY YEAR(CreationDate)
ORDER BY creation_year;
