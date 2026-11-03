-- Recovered SQL statement 79
-- Original execution order preserved.

SELECT
    CASE
        WHEN Score > 0 THEN 'Positive score'
        WHEN Score = 0 THEN 'Zero score'
        ELSE 'Negative score'
    END AS score_category,
    COUNT(*) AS question_count,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2
    ) AS percentage
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
  AND EPOCH(ClosedDate) <> 0
GROUP BY score_category
ORDER BY question_count DESC;
