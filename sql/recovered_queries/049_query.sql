-- Recovered SQL statement 49
-- Original execution order preserved.

SELECT
    COUNT(*) AS orphaned_answers,
    COUNT(u.Id) AS owners_found_in_users,
    COUNT(*) - COUNT(u.Id) AS owners_missing_from_users
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
) a
ANTI JOIN read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
) q
ON TRY_CAST(CAST(a.ParentId AS VARCHAR) AS BIGINT) = q.Id
LEFT JOIN read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/processed/users.parquet'
) u
ON a.OwnerUserId = u.Id
WHERE a.PostTypeId = 2;
