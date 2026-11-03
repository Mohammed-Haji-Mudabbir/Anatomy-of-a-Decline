-- Recovered SQL statement 29
-- Original execution order preserved.

SELECT
    COUNT(*) AS total_records,
    COUNT(LinkTypeId) AS valid_link_types,
    COUNT(*) - COUNT(LinkTypeId) AS missing_link_types
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/postlinks.parquet'
);
