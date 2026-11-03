-- Recovered SQL statement 56
-- Original execution order preserved.

SELECT
    YEAR(CreationDate) AS post_year,
    PostTypeId,
    COUNT(*) AS owner_zero_records
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE OwnerUserId = 0
GROUP BY YEAR(CreationDate), PostTypeId
ORDER BY post_year, PostTypeId;
