-- Recovered SQL statement 101
-- Original execution order preserved.

WITH questions AS (
    SELECT
        Id AS question_id,
        YEAR(CreationDate) AS creation_year,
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
),
yearly AS (
    SELECT
        q.creation_year,
        q.score_group,
        MEDIAN(
            EPOCH(a.first_answer_date - q.CreationDate) / 3600
        ) AS median_hours
    FROM questions q
    JOIN first_answers a
        ON q.question_id = a.question_id
    WHERE a.first_answer_date >= q.CreationDate
      AND q.creation_year BETWEEN 2015 AND 2023
    GROUP BY q.creation_year, q.score_group
)
SELECT
    score_group,
    ROUND(MAX(median_hours) FILTER (WHERE creation_year = 2015), 2)
        AS median_2015,
    ROUND(MAX(median_hours) FILTER (WHERE creation_year = 2023), 2)
        AS median_2023,
    ROUND(
        100.0 * (
            MAX(median_hours) FILTER (WHERE creation_year = 2023)
            / MAX(median_hours) FILTER (WHERE creation_year = 2015) - 1
        ), 2
    ) AS increase_percentage
FROM yearly
GROUP BY score_group
ORDER BY score_group;
