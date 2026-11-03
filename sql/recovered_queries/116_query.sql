-- Recovered SQL statement 116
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
),
shares AS (
    SELECT
        t.tag,
        100.0 * COUNT(*) FILTER (WHERE t.creation_year = 2015)
            / MAX(y.total_questions) FILTER (WHERE y.creation_year = 2015)
            AS share_2015,
        100.0 * COUNT(*) FILTER (WHERE t.creation_year = 2023)
            / MAX(y.total_questions) FILTER (WHERE y.creation_year = 2023)
            AS share_2023
    FROM question_tags t
    JOIN yearly_totals y
        ON t.creation_year = y.creation_year
    WHERE t.creation_year IN (2015, 2023)
    GROUP BY t.tag
    HAVING COUNT(*) FILTER (WHERE t.creation_year = 2015) >= 1000
)
SELECT
    tag,
    ROUND(share_2015, 2) AS share_2015,
    ROUND(share_2023, 2) AS share_2023,
    ROUND(share_2023 - share_2015, 2) AS percentage_point_change
FROM shares
ORDER BY percentage_point_change DESC
LIMIT 20;
