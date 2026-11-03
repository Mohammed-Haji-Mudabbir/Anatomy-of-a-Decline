-- Recovered SQL statement 12
-- Original execution order preserved.

SELECT COUNT(*) AS total_postlinks
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/postlinks.parquet'
);
