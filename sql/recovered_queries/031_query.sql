-- Recovered SQL statement 31
-- Original execution order preserved.

SELECT
    MIN(CreationDate) AS first_post_date,
    MAX(CreationDate) AS last_post_date
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
);
