-- Recovered SQL statement 47
-- Original execution order preserved.

SELECT
    YEAR(a.CreationDate) AS answer_year,
    COUNT(*) AS orphaned_answers
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
) a
ANTI JOIN read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
) q
ON TRY_CAST(CAST(a.ParentId AS VARCHAR) AS BIGINT) = q.Id
WHERE a.PostTypeId = 2
GROUP BY YEAR(a.CreationDate)
ORDER BY answer_year;
