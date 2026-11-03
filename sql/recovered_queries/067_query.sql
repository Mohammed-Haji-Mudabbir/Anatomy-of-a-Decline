-- Recovered SQL statement 67
-- Original execution order preserved.

SELECT
    COUNT(*) AS non_epoch_closed_questions,
    COUNT(*) FILTER (
        WHERE ClosedDate >= CreationDate
    ) AS valid_date_order,
    COUNT(*) FILTER (
        WHERE ClosedDate < CreationDate
    ) AS closure_before_creation
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
  AND EPOCH(ClosedDate) <> 0;
