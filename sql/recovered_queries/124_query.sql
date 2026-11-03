-- Recovered SQL statement 124
-- Original execution order preserved.

WITH question_tags AS (
    SELECT
        Id,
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
technology_questions AS (
    SELECT
        creation_year,
        COUNT(DISTINCT Id) AS unique_technology_questions
    FROM question_tags
    WHERE tag IN ('python', 'reactjs', 'typescript')
    GROUP BY creation_year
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
    y.creation_year,
    t.unique_technology_questions,
    y.total_questions,
    ROUND(
        100.0 * t.unique_technology_questions / y.total_questions,
        2
    ) AS true_combined_share
FROM yearly_totals y
JOIN technology_questions t USING (creation_year)
ORDER BY y.creation_year;
