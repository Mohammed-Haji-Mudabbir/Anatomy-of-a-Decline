-- Recovered SQL statement 45
-- Original execution order preserved.

WITH orphaned AS (
    SELECT
        TRY_CAST(CAST(a.ParentId AS VARCHAR) AS BIGINT) AS parent_id
    FROM read_parquet(
        'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    ) a
    ANTI JOIN read_parquet(
        'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    ) q
    ON TRY_CAST(CAST(a.ParentId AS VARCHAR) AS BIGINT) = q.Id
    WHERE a.PostTypeId = 2
)
SELECT COUNT(*) AS orphaned_answers
FROM orphaned;
