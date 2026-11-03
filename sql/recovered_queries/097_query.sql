-- Recovered SQL statement 97
-- Original execution order preserved.

SELECT
    ParentId,
    typeof(ParentId) AS parent_id_type,
    TRY_CAST(ParentId AS VARCHAR) AS parent_id_text,
    TRY_CAST(ParentId AS BIGINT) AS parent_id_numeric
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 2
LIMIT 10;
