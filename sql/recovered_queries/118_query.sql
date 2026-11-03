-- Recovered SQL statement 118
-- Original execution order preserved.

WITH question_tags AS (
    SELECT
        YEAR(CreationDate) AS creation_year,
        UNNEST(
            STRING_SPLIT(
                TRIM(BOTH '|' FROM CAST(Tags AS VARCHAR)),
                '|'
            )
        ) AS tag
    FROM read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    )
    WHERE PostTypeId = 1
      AND Tags IS NOT NULL
),
yearly_totals AS (
    SELECT
        YEAR(CreationDate) AS creation_year,
        COUNT(*) AS total_questions
    FROM read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    )
    WHERE PostTypeId = 1
    GROUP BY creation_year
)
SELECT
    t.creation_year,
    COUNT(*) AS python_questions,
    MAX(y.total_questions) AS total_questions,
    ROUND(
        100.0 * COUNT(*) / MAX(y.total_questions), 2
    ) AS python_share_percentage
FROM question_tags t
JOIN yearly_totals y
    ON t.creation_year = y.creation_year
WHERE t.tag = 'python'
GROUP BY t.creation_year
ORDER BY t.creation_year;
