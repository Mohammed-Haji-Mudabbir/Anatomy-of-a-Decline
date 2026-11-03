-- Recovered SQL statement 71
-- Original execution order preserved.

SELECT
    YEAR(CreationDate) AS creation_year,
    COUNT(*) AS closed_questions,
    COUNT(*) FILTER (
        WHERE EPOCH(ClosedDate - CreationDate) / 86400 > 365
    ) AS closed_after_one_year,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE EPOCH(ClosedDate - CreationDate) / 86400 > 365
        ) / COUNT(*), 2
    ) AS over_one_year_percentage
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
  AND EPOCH(ClosedDate) <> 0
GROUP BY YEAR(CreationDate)
ORDER BY creation_year;
