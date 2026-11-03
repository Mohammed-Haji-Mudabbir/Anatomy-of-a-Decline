-- Recovered SQL statement 52
-- Original execution order preserved.

SELECT
    a.OwnerUserId,
    COUNT(*) AS affected_answers,
    MIN(a.CreationDate) AS first_answer,
    MAX(a.CreationDate) AS last_answer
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
WHERE a.PostTypeId = 2
GROUP BY a.OwnerUserId
ORDER BY affected_answers DESC;
