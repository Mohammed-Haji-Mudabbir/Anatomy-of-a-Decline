-- Recovered SQL statement 20
-- Original execution order preserved.

SELECT
    COUNT(*) AS total_users,
    COUNT(DISTINCT Id) AS unique_user_ids,
    COUNT(*) - COUNT(DISTINCT Id) AS duplicate_ids
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/processed/users.parquet'
);
