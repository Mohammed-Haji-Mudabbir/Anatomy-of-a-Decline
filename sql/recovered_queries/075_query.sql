-- Recovered SQL statement 75
-- Original execution order preserved.

SELECT
    YEAR(CreationDate) AS creation_year,
    COUNT(*) AS total_questions,
    COUNT(*) FILTER (
        WHERE EPOCH(ClosedDate) = 0
    ) AS epoch_closed_date,
    COUNT(*) FILTER (
        WHERE EPOCH(ClosedDate) <> 0
    ) AS recorded_closed_date,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE EPOCH(ClosedDate) = 0
        ) / COUNT(*), 2
    ) AS epoch_percentage
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
GROUP BY YEAR(CreationDate)
ORDER BY creation_year;
