-- Recovered SQL statement 10
-- Original execution order preserved.

SELECT
    COUNT(*) AS total_users,
    COUNT(TRY_CAST(CAST(Reputation AS VARCHAR) AS BIGINT)) AS valid_reputation,
    COUNT(*) - COUNT(TRY_CAST(CAST(Reputation AS VARCHAR) AS BIGINT)) AS invalid_reputation
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/processed/users.parquet'
);
