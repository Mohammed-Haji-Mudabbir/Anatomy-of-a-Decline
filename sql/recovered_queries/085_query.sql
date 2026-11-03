-- Recovered SQL statement 85
-- Original execution order preserved.

SELECT
    CASE
        WHEN Score < 0 THEN 'Negative'
        WHEN Score = 0 THEN 'Zero'
        ELSE 'Positive'
    END AS score_group,
    COUNT(*) AS question_count,
    ROUND(AVG(AnswerCount), 2) AS avg_answers,
    MEDIAN(AnswerCount) AS median_answers,
    ROUND(AVG(ViewCount), 2) AS avg_views,
    MEDIAN(ViewCount) AS median_views
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
GROUP BY score_group
ORDER BY score_group;
