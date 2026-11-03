-- Recovered SQL statement 88
-- Original execution order preserved.

SELECT
    CASE
        WHEN Score < 0 THEN 'Negative'
        WHEN Score = 0 THEN 'Zero'
        ELSE 'Positive'
    END AS score_group,
    COUNT(*) AS total_questions,
    COUNT(*) FILTER (WHERE AnswerCount = 0) AS unanswered_questions,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE AnswerCount = 0)
        / COUNT(*), 2
    ) AS unanswered_rate_percentage
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
GROUP BY score_group
ORDER BY score_group;
