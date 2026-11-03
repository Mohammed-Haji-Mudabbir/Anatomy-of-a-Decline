-- Recovered SQL statement 57
-- Original execution order preserved.

SELECT
    YEAR(CreationDate) AS post_year,
    PostTypeId,
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE OwnerUserId = 0) AS owner_zero_records,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE OwnerUserId = 0)
        / COUNT(*), 2
    ) AS owner_zero_percentage
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId IN (1, 2)
GROUP BY YEAR(CreationDate), PostTypeId
ORDER BY post_year, PostTypeId;
