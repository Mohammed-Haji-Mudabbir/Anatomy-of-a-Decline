-- Recovered SQL statement 46
-- Original execution order preserved.

SELECT
    MIN(CreationDate) AS earliest_answer_date,
    MAX(CreationDate) AS latest_answer_date
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 2
AND Id IN (
    SELECT a.Id
    FROM read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    ) a
    ANTI JOIN read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    ) q
    ON TRY_CAST(CAST(a.ParentId AS VARCHAR) AS BIGINT) = q.Id
);
