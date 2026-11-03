-- Recovered SQL statement 99
-- Original execution order preserved.

WITH questions AS (
    SELECT
        Id AS question_id,
        Score,
        CreationDate,
        CASE
            WHEN Score < 0 THEN 'Negative'
            WHEN Score = 0 THEN 'Zero'
            ELSE 'Positive'
        END AS score_group
    FROM read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    )
    WHERE PostTypeId = 1
),
first_answers AS (
    SELECT
        TRY_CAST(CAST(ParentId AS VARCHAR) AS BIGINT) AS question_id,
        MIN(CreationDate) AS first_answer_date
    FROM read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    )
    WHERE PostTypeId = 2
    GROUP BY question_id
)
SELECT
    q.score_group,
    COUNT(*) AS questions_with_answers,
    ROUND(
        MEDIAN(EPOCH(a.first_answer_date - q.CreationDate) / 3600),
        2
    ) AS median_hours_to_first_answer,
    ROUND(
        AVG(EPOCH(a.first_answer_date - q.CreationDate) / 3600),
        2
    ) AS avg_hours_to_first_answer
FROM questions q
JOIN first_answers a
    ON q.question_id = a.question_id
WHERE a.first_answer_date >= q.CreationDate
GROUP BY q.score_group
ORDER BY q.score_group;
