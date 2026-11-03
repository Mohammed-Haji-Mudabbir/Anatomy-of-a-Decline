-- Recovered SQL statement 41
-- Original execution order preserved.

SELECT
    COUNT(*) AS total_posts,
    COUNT(NULLIF(TRIM(CAST(ParentId AS VARCHAR)), '')) AS valid_parent_ids,
    COUNT(*) - COUNT(NULLIF(TRIM(CAST(ParentId AS VARCHAR)), '')) AS empty_parent_ids
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
);
