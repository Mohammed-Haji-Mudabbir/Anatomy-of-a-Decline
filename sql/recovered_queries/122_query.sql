-- Recovered SQL statement 122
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
tag_counts AS (
    SELECT
        creation_year,
        COUNT(*) FILTER (WHERE tag = 'reactjs') AS react_count,
        COUNT(*) FILTER (WHERE tag = 'typescript') AS typescript_count
    FROM question_tags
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
    t.creation_year,
    t.react_count,
    ROUND(100.0 * t.react_count / y.total_questions, 2) AS react_share,
    t.typescript_count,
    ROUND(100.0 * t.typescript_count / y.total_questions, 2) AS typescript_share
FROM tag_counts t
JOIN yearly_totals y USING (creation_year)
ORDER BY t.creation_year;
