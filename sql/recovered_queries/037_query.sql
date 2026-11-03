-- Recovered SQL statement 37
-- Original execution order preserved.

SELECT
    COUNT(*) FILTER (WHERE Id IS NULL) AS null_id,
    COUNT(*) FILTER (WHERE CreationDate IS NULL) AS null_date,
    COUNT(*) FILTER (WHERE PostId IS NULL) AS null_post_id,
    COUNT(*) FILTER (WHERE RelatedPostId IS NULL) AS null_related_id,
    COUNT(*) FILTER (WHERE LinkTypeId IS NULL) AS null_link_type
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/postlinks.parquet'
);
