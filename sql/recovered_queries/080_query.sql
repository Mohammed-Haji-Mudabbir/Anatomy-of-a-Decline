-- Recovered SQL statement 80
-- Original execution order preserved.

SELECT
    CASE
        WHEN EPOCH(ClosedDate) = 0 THEN 'Epoch timestamp'
        ELSE 'Recorded closure'
    END AS closure_group,
    COUNT(*) AS total_questions,
    COUNT(*) FILTER (WHERE Score > 0) AS positive_score,
    COUNT(*) FILTER (WHERE Score = 0) AS zero_score,
    COUNT(*) FILTER (WHERE Score < 0) AS negative_score,
    ROUND(100.0 * COUNT(*) FILTER (WHERE Score < 0) / COUNT(*), 2)
        AS negative_score_percentage
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
GROUP BY closure_group;
