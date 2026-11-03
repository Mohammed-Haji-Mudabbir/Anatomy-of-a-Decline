-- Recovered SQL statement 36
-- Original execution order preserved.

SELECT
    COUNT(*) FILTER (WHERE Id IS NULL) AS null_id,
    COUNT(*) FILTER (WHERE CreationDate IS NULL) AS null_creation_date,
    COUNT(*) FILTER (WHERE PostTypeId IS NULL) AS null_post_type,
    COUNT(*) FILTER (WHERE OwnerUserId IS NULL) AS null_owner,
    COUNT(*) FILTER (WHERE Tags IS NULL) AS null_tags,
    COUNT(*) FILTER (WHERE Title IS NULL) AS null_title
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
);
