-- Recovered SQL statement 9
-- Original execution order preserved.

SELECT
    Reputation,
    TRY_CAST(CAST(Reputation AS VARCHAR) AS BIGINT) AS reputation_number
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/processed/users.parquet'
)
LIMIT 10;
