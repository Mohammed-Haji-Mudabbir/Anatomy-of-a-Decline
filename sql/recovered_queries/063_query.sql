-- Recovered SQL statement 63
-- Original execution order preserved.

SELECT
    CASE
        WHEN OwnerUserId = 0 THEN 'Owner ID 0'
        ELSE 'Other Owner IDs'
    END AS owner_category,
    COUNT(*) AS epoch_closed_questions
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
  AND EPOCH(ClosedDate) = 0
GROUP BY owner_category;
