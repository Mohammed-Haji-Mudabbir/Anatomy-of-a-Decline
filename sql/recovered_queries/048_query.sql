-- Recovered SQL statement 48
-- Original execution order preserved.

SELECT
    COUNT(*) AS orphaned_answers,
    COUNT(OwnerUserId) AS answers_with_owner,
    COUNT(*) - COUNT(OwnerUserId) AS answers_without_owner
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
) a
ANTI JOIN read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
) q
ON TRY_CAST(CAST(a.ParentId AS VARCHAR) AS BIGINT) = q.Id
WHERE a.PostTypeId = 2;
