-- Recovered SQL statement 53
-- Original execution order preserved.

SELECT
    PostTypeId,
    COUNT(*) AS records_with_owner_zero
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE OwnerUserId = 0
GROUP BY PostTypeId
ORDER BY PostTypeId;
