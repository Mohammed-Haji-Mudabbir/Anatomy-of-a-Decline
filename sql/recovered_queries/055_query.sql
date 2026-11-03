-- Recovered SQL statement 55
-- Original execution order preserved.

SELECT
    YEAR(CreationDate) AS post_year,
    COUNT(*) AS total_posts,
    COUNT(*) FILTER (WHERE OwnerUserId = 0) AS owner_zero_records,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE OwnerUserId = 0)
        / COUNT(*), 2
    ) AS owner_zero_percentage
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
GROUP BY YEAR(CreationDate)
ORDER BY post_year;
