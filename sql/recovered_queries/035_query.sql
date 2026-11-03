-- Recovered SQL statement 35
-- Original execution order preserved.

SELECT
    COUNT(*) FILTER (WHERE Id IS NULL) AS null_id,
    COUNT(*) FILTER (WHERE CreationDate IS NULL) AS null_creation_date,
    COUNT(*) FILTER (WHERE LastAccessDate IS NULL) AS null_last_access,
    COUNT(*) FILTER (WHERE Reputation IS NULL) AS null_reputation,
    COUNT(*) FILTER (WHERE AccountId IS NULL) AS null_account_id
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/processed/users.parquet'
);
