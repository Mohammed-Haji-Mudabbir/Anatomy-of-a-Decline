-- Recovered SQL statement 19
-- Original execution order preserved.

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT Id) AS unique_post_ids,
    COUNT(*) - COUNT(DISTINCT Id) AS duplicate_ids
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
);
