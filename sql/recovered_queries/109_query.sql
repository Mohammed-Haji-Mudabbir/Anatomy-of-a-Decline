-- Recovered SQL statement 109
-- Original execution order preserved.

SELECT
    YEAR(CreationDate) AS creation_year,
    COUNT(*) AS total_questions,
    ROUND(AVG(Score), 3) AS avg_score,
    MEDIAN(Score) AS median_score,
    ROUND(AVG(ViewCount), 2) AS avg_views,
    MEDIAN(ViewCount) AS median_views,
    ROUND(AVG(FavoriteCount), 3) AS avg_favorites
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
GROUP BY creation_year
ORDER BY creation_year;
