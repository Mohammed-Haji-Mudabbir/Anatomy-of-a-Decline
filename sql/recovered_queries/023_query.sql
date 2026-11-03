-- Recovered SQL statement 23
-- Original execution order preserved.

SELECT
    COUNT(*) AS total_users,
    COUNT(Id) AS non_null_ids,
    COUNT(*) - COUNT(Id) AS missing_ids
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/processed/users.parquet'
);
