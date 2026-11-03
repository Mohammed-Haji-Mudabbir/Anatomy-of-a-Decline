-- Recovered SQL statement 8
-- Original execution order preserved.

SELECT
    Reputation,
    TRY_CAST(encode(Reputation) AS BIGINT) AS reputation_number
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/processed/users.parquet'
)
LIMIT 10;
