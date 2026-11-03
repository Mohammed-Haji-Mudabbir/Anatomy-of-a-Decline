-- Recovered SQL statement 96
-- Original execution order preserved.

WITH answers AS (
    SELECT
        TRY_CAST(ParentId AS BIGINT) AS question_id,
        CreationDate AS answer_date
    FROM read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    )
    WHERE PostTypeId = 2
      AND TRY_CAST(ParentId AS BIGINT) IS NOT NULL
),
questions AS (
    SELECT
        Id AS question_id,
        CreationDate AS question_date
    FROM read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    )
    WHERE PostTypeId = 1
)
SELECT
    COUNT(*) AS matched_answer_records,
    COUNT(*) FILTER (
        WHERE a.answer_date >= q.question_date
    ) AS answers_after_question,
    COUNT(*) FILTER (
        WHERE a.answer_date < q.question_date
    ) AS answers_before_question
FROM answers a
JOIN questions q
    ON a.question_id = q.question_id;
