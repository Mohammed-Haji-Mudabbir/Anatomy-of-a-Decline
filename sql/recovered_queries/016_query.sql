-- Recovered SQL statement 16
-- Original execution order preserved.

SELECT SUM(total_records) AS total_posts
FROM (
    SELECT COUNT(*) AS total_records
    FROM read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    )
    GROUP BY PostTypeId
);
