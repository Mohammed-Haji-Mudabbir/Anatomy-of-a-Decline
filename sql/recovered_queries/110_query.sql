-- Recovered SQL statement 110
-- Original execution order preserved.

WITH yearly AS (
    SELECT
        YEAR(CreationDate) AS creation_year,
        AVG(Score) AS avg_score,
        AVG(ViewCount) AS avg_views,
        MEDIAN(ViewCount) AS median_views
    FROM read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    )
    WHERE PostTypeId = 1
    GROUP BY creation_year
)
SELECT
    ROUND(
        100.0 * (
            MAX(avg_score) FILTER (WHERE creation_year = 2023)
            / MAX(avg_score) FILTER (WHERE creation_year = 2015) - 1
        ), 2
    ) AS avg_score_change_pct,
    ROUND(
        100.0 * (
            MAX(avg_views) FILTER (WHERE creation_year = 2023)
            / MAX(avg_views) FILTER (WHERE creation_year = 2015) - 1
        ), 2
    ) AS avg_views_change_pct,
    ROUND(
        100.0 * (
            MAX(median_views) FILTER (WHERE creation_year = 2023)
            / MAX(median_views) FILTER (WHERE creation_year = 2015) - 1
        ), 2
    ) AS median_views_change_pct
FROM yearly;
