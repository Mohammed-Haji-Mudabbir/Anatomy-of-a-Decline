-- Recovered SQL statement 74
-- Original execution order preserved.

SELECT
    YEAR(CreationDate) AS creation_year,
    COUNT(*) AS total_questions,
    COUNT(*) FILTER (
        WHERE EPOCH(ClosedDate) <> 0
    ) AS recorded_closed_questions,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE EPOCH(ClosedDate) <> 0
        ) / COUNT(*), 2
    ) AS recorded_closure_percentage
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
GROUP BY YEAR(CreationDate)
ORDER BY creation_year;
