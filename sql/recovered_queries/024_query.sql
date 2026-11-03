-- Recovered SQL statement 24
-- Original execution order preserved.

SELECT
    COUNT(*) AS total_records,
    COUNT(Id) AS non_null_ids,
    COUNT(*) - COUNT(Id) AS missing_ids
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/postlinks.parquet'
);
