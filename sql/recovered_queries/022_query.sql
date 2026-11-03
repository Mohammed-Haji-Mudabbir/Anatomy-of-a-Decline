-- Recovered SQL statement 22
-- Original execution order preserved.

SELECT
    COUNT(*) AS total_posts,
    COUNT(Id) AS non_null_ids,
    COUNT(*) - COUNT(Id) AS missing_ids
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
);
