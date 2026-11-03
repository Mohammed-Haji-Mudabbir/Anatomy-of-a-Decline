-- Recovered SQL statement 3
-- Original execution order preserved.

SELECT COUNT(*) AS processed_users
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/processed/users.parquet'
);
