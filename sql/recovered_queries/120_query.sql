-- Recovered SQL statement 120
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
shares AS (
    SELECT
        creation_year,
        ROUND(
            100.0 * COUNT(*) FILTER (WHERE tag = 'python')
            / MAX(COUNT(*)) OVER (PARTITION BY creation_year), 2
        ) AS python_share,
        ROUND(
            100.0 * COUNT(*) FILTER (WHERE tag = 'javascript')
            / MAX(COUNT(*)) OVER (PARTITION BY creation_year), 2
        ) AS javascript_share,
        ROUND(
            100.0 * COUNT(*) FILTER (WHERE tag = 'java')
            / MAX(COUNT(*)) OVER (PARTITION BY creation_year), 2
        ) AS java_share
    FROM question_tags
    GROUP BY creation_year
)
SELECT *
FROM shares
WHERE python_share > javascript_share
  AND python_share > java_share
ORDER BY creation_year
LIMIT 1;
