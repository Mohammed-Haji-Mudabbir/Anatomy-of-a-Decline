-- Recovered SQL statement 108
-- Original execution order preserved.

WITH yearly AS (
    SELECT
        YEAR(CreationDate) AS creation_year,
        COUNT(*) AS total_questions,
        COUNT(*) FILTER (WHERE AnswerCount = 0) AS unanswered_questions
    FROM read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    )
    WHERE PostTypeId = 1
    GROUP BY creation_year
)
SELECT
    ROUND(
        100.0 * MAX(unanswered_questions) FILTER (WHERE creation_year = 2015)
        / MAX(total_questions) FILTER (WHERE creation_year = 2015), 2
    ) AS unanswered_rate_2015,
    ROUND(
        100.0 * MAX(unanswered_questions) FILTER (WHERE creation_year = 2023)
        / MAX(total_questions) FILTER (WHERE creation_year = 2023), 2
    ) AS unanswered_rate_2023,
    ROUND(
        100.0 * (
            MAX(unanswered_questions) FILTER (WHERE creation_year = 2023)
            / MAX(total_questions) FILTER (WHERE creation_year = 2023)::DOUBLE
            -
            MAX(unanswered_questions) FILTER (WHERE creation_year = 2015)
            / MAX(total_questions) FILTER (WHERE creation_year = 2015)::DOUBLE
        ), 2
    ) AS percentage_point_increase
FROM yearly;
