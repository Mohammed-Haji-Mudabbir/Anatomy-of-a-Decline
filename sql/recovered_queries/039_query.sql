-- Recovered SQL statement 39
-- Original execution order preserved.

SELECT
    typeof(ParentId) AS parent_id_type,
    COUNT(*) AS total_records
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
GROUP BY typeof(ParentId);
