-- Recovered SQL statement 87
-- Original execution order preserved.

SELECT
    CASE
        WHEN Score < 0 THEN 'Negative'
        WHEN Score = 0 THEN 'Zero'
        ELSE 'Positive'
    END AS score_group,
    COUNT(*) AS unanswered_questions,
    ROUND(AVG(ViewCount), 2) AS avg_views,
    MEDIAN(ViewCount) AS median_views
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
  AND AnswerCount = 0
GROUP BY score_group
ORDER BY score_group;
