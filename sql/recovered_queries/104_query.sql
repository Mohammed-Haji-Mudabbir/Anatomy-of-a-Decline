-- Recovered SQL statement 104
-- Original execution order preserved.

WITH yearly AS (
    SELECT
        YEAR(CreationDate) AS creation_year,
        COUNT(*) FILTER (WHERE PostTypeId = 1) AS questions,
        COUNT(*) FILTER (WHERE PostTypeId = 2) AS answers
    FROM read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    )
    WHERE PostTypeId IN (1, 2)
    GROUP BY creation_year
)
SELECT
    creation_year,
    questions,
    answers,
    ROUND(answers::DOUBLE / questions, 3) AS answers_per_question
FROM yearly
ORDER BY creation_year;
