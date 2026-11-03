-- Recovered SQL statement 40
-- Original execution order preserved.

SELECT
    ParentId,
    CAST(ParentId AS VARCHAR) AS parent_id_text,
    TRY_CAST(CAST(ParentId AS VARCHAR) AS BIGINT) AS parent_id_number
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE ParentId IS NOT NULL
LIMIT 10;
