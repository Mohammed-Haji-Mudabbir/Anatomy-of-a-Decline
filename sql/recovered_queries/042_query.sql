-- Recovered SQL statement 42
-- Original execution order preserved.

SELECT
    PostTypeId,
    COUNT(*) AS total_records,
    COUNT(NULLIF(TRIM(CAST(ParentId AS VARCHAR)), '')) AS records_with_parent
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
GROUP BY PostTypeId
ORDER BY PostTypeId;
