-- Recovered SQL statement 58
-- Original execution order preserved.

SELECT
    CASE
        WHEN ClosedDate IS NULL THEN 'Not Closed'
        ELSE 'Closed'
    END AS closure_status,
    COUNT(*) AS question_count
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
  AND OwnerUserId = 0
GROUP BY closure_status
ORDER BY question_count DESC;
