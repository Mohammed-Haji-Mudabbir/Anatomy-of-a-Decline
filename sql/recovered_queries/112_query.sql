-- Recovered SQL statement 112
-- Original execution order preserved.

WITH question_tags AS (
    SELECT
        YEAR(CreationDate) AS creation_year,
        UNNEST(
            STRING_SPLIT(
                REGEXP_REPLACE(
                    CAST(Tags AS VARCHAR),
                    '[<>]',
                    ' ',
                    'g'
                ),
                ' '
            )
        ) AS tag
    FROM read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    )
    WHERE PostTypeId = 1
      AND Tags IS NOT NULL
)
SELECT
    tag,
    COUNT(*) FILTER (WHERE creation_year = 2015) AS questions_2015,
    COUNT(*) FILTER (WHERE creation_year = 2023) AS questions_2023,
    ROUND(
        100.0 * (
            COUNT(*) FILTER (WHERE creation_year = 2023)::DOUBLE
            / NULLIF(COUNT(*) FILTER (WHERE creation_year = 2015), 0)
            - 1
        ), 2
    ) AS change_percentage
FROM question_tags
WHERE creation_year IN (2015, 2023)
GROUP BY tag
HAVING COUNT(*) FILTER (WHERE creation_year = 2015) >= 1000
ORDER BY change_percentage
LIMIT 20;
