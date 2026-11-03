-- Recovered SQL statement 90
-- Original execution order preserved.

SELECT
    CASE
        WHEN Score < 0 THEN 'Negative'
        WHEN Score = 0 THEN 'Zero'
        ELSE 'Positive'
    END AS score_group,
    COUNT(*) FILTER (WHERE AnswerCount = 0) AS zero_answers,
    COUNT(*) FILTER (WHERE AnswerCount = 1) AS one_answer,
    COUNT(*) FILTER (WHERE AnswerCount BETWEEN 2 AND 5) AS two_to_five_answers,
    COUNT(*) FILTER (WHERE AnswerCount > 5) AS more_than_five_answers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE AnswerCount > 1)
        / COUNT(*), 2
    ) AS multiple_answer_rate
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
GROUP BY score_group
ORDER BY score_group;
