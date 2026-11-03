-- Recovered SQL statement 5
-- Original execution order preserved.

SELECT Id, Reputation, typeof(Reputation)
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/processed/users.parquet'
)
LIMIT 5;
