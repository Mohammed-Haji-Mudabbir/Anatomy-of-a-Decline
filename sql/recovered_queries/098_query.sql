-- Recovered SQL statement 98
-- Original execution order preserved.

SELECT
    COUNT(*) AS total_answers,
    COUNT(*) FILTER (
        WHERE TRY_CAST(CAST(ParentId AS VARCHAR) AS BIGINT) IS NOT NULL
    ) AS valid_parent_ids,
    COUNT(*) FILTER (
        WHERE TRY_CAST(CAST(ParentId AS VARCHAR) AS BIGINT) IS NULL
    ) AS invalid_parent_ids
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 2;
