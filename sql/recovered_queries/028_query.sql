-- Recovered SQL statement 28
-- Original execution order preserved.

SELECT
    LinkTypeId,
    COUNT(*) AS total_links
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/postlinks.parquet'
)
GROUP BY LinkTypeId
ORDER BY LinkTypeId;
