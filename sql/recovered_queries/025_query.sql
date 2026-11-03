-- Recovered SQL statement 25
-- Original execution order preserved.

SELECT
    COUNT(*) AS total_records,
    COUNT(PostId) AS valid_post_ids,
    COUNT(RelatedPostId) AS valid_related_post_ids,
    COUNT(*) FILTER (WHERE PostId IS NULL OR RelatedPostId IS NULL) AS missing_relationships
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/postlinks.parquet'
);
