-- Recovered SQL statement 7
-- Original execution order preserved.

SELECT
    Reputation,
    hex(Reputation) AS reputation_hex
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/processed/users.parquet'
)
LIMIT 5;
