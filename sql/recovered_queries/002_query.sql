-- Recovered SQL statement 2
-- Original execution order preserved.

SELECT COUNT(*) AS total_users
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/users.parquet'
);
