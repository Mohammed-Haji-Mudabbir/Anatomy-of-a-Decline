-- Recovered SQL statement 50
-- Original execution order preserved.

SELECT
    YEAR(a.CreationDate) AS answer_year,
    COUNT(*) AS answers_with_missing_owners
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
GROUP BY YEAR(a.CreationDate)
ORDER BY answer_year;
