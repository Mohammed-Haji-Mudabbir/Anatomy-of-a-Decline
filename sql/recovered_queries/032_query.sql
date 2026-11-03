-- Recovered SQL statement 32
-- Original execution order preserved.

SELECT
    MIN(CreationDate) AS first_user_date,
    MAX(CreationDate) AS last_user_date
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/processed/users.parquet'
);
