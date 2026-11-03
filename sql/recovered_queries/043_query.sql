-- Recovered SQL statement 43
-- Original execution order preserved.

SELECT
    COUNT(*) AS total_answers,
    COUNT(TRY_CAST(CAST(ParentId AS VARCHAR) AS BIGINT)) AS valid_parent_ids,
    COUNT(*) - COUNT(TRY_CAST(CAST(ParentId AS VARCHAR) AS BIGINT)) AS invalid_parent_ids
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 2;
