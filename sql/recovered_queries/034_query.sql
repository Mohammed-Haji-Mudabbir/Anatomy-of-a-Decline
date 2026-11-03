-- Recovered SQL statement 34
-- Original execution order preserved.

SELECT
    MIN(TRY_CAST(CAST(Reputation AS VARCHAR) AS BIGINT)) AS min_reputation,
    MAX(TRY_CAST(CAST(Reputation AS VARCHAR) AS BIGINT)) AS max_reputation
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/processed/users.parquet'
);
