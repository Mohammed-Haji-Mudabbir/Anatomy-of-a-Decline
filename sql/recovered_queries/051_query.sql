-- Recovered SQL statement 51
-- Original execution order preserved.

SELECT
    COUNT(*) AS affected_answers,
    COUNT(DISTINCT a.OwnerUserId) AS distinct_missing_users
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
) a
ANTI JOIN read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
) q
ON TRY_CAST(CAST(a.ParentId AS VARCHAR) AS BIGINT) = q.Id
ANTI JOIN read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/processed/users.parquet'
) u
ON a.OwnerUserId = u.Id
WHERE a.PostTypeId = 2;
