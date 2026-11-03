-- Recovered SQL statement 111
-- Original execution order preserved.

WITH question_data AS (
    SELECT
        Id,
        YEAR(CreationDate) AS creation_year,
        CreationDate,
        ViewCount
    FROM read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    )
    WHERE PostTypeId = 1
),
next_activity AS (
    SELECT
        Id,
        MIN(CreationDate) AS first_year_later_date
    FROM read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    )
    WHERE PostTypeId = 1
    GROUP BY Id
)
SELECT
    creation_year,
    COUNT(*) AS question_count,
    ROUND(AVG(ViewCount), 2) AS avg_lifetime_views,
    MEDIAN(ViewCount) AS median_lifetime_views
FROM question_data
WHERE creation_year BETWEEN 2015 AND 2022
GROUP BY creation_year
ORDER BY creation_year;
