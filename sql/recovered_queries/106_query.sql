-- Recovered SQL statement 106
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
),
ratios AS (
    SELECT
        creation_year,
        answers::DOUBLE / questions AS answers_per_question
    FROM yearly
)
SELECT
    ROUND(MAX(answers_per_question) FILTER (WHERE creation_year = 2015), 3)
        AS ratio_2015,
    ROUND(MAX(answers_per_question) FILTER (WHERE creation_year = 2023), 3)
        AS ratio_2023,
    ROUND(
        100.0 * (
            MAX(answers_per_question) FILTER (WHERE creation_year = 2023)
            / MAX(answers_per_question) FILTER (WHERE creation_year = 2015) - 1
        ), 2
    ) AS percentage_change
FROM ratios;
