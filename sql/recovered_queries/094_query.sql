-- Recovered SQL statement 94
-- Original execution order preserved.

WITH question_data AS (
    SELECT
        YEAR(CreationDate) AS creation_year,
        CASE
            WHEN Score < 0 THEN 'Negative'
            WHEN Score = 0 THEN 'Zero'
            ELSE 'Positive'
        END AS score_group,
        AnswerCount
    FROM read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    )
    WHERE PostTypeId = 1
)
SELECT
    creation_year,
    score_group,
    COUNT(*) AS total_questions,
    ROUND(AVG(AnswerCount), 2) AS avg_answers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE AnswerCount > 0)
        / COUNT(*), 2
    ) AS answer_rate
FROM question_data
GROUP BY creation_year, score_group
ORDER BY creation_year, score_group;
