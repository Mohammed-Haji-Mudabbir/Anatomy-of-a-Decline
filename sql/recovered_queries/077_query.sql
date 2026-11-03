-- Recovered SQL statement 77
-- Original execution order preserved.

SELECT
    CASE
        WHEN EPOCH(ClosedDate) = 0 THEN 'Epoch timestamp'
        ELSE 'Recorded closure date'
    END AS closure_field_status,
    ROUND(AVG(ViewCount), 2) AS avg_views,
    MEDIAN(ViewCount) AS median_views,
    ROUND(AVG(FavoriteCount), 2) AS avg_favorites,
    MEDIAN(FavoriteCount) AS median_favorites
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
GROUP BY closure_field_status;
