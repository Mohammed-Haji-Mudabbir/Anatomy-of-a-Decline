-- Recovered SQL statement 33
-- Original execution order preserved.

SELECT
    MIN(CreationDate) AS first_link_date,
    MAX(CreationDate) AS last_link_date
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/postlinks.parquet'
);
