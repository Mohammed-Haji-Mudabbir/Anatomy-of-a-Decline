-- Recovered SQL statement 65
-- Original execution order preserved.

SELECT
    COUNT(*) AS total_questions,
    COUNT(*) FILTER (
        WHERE EPOCH(ClosedDate) = 0
    ) AS epoch_closed_date,
    COUNT(*) FILTER (
        WHERE EPOCH(ClosedDate) <> 0
          AND ClosedDate IS NOT NULL
    ) AS non_epoch_closed_date,
    COUNT(*) FILTER (
        WHERE ClosedDate IS NULL
    ) AS null_closed_date
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1;
