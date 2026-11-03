-- Recovered SQL statement 17
-- Original execution order preserved.

SELECT COUNT(*) AS total_posts
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
);
