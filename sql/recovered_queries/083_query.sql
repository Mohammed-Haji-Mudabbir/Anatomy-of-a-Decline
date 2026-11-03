-- Recovered SQL statement 83
-- Original execution order preserved.

SELECT
    YEAR(CreationDate) AS creation_year,
    CASE
        WHEN EPOCH(ClosedDate) = 0 THEN 'Epoch timestamp'
        ELSE 'Recorded closure'
    END AS closure_group,
    COUNT(*) AS total_questions,
    COUNT(*) FILTER (WHERE Score < 0) AS negative_questions,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE Score < 0) / COUNT(*), 2
    ) AS negative_percentage
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
GROUP BY creation_year, closure_group
ORDER BY creation_year, closure_group;
