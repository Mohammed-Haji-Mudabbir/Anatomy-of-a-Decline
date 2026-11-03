-- Recovered SQL statement 64
-- Original execution order preserved.

SELECT
    PostTypeId,
    COUNT(*) AS total_records,
    COUNT(*) FILTER (
        WHERE EPOCH(ClosedDate) = 0
    ) AS epoch_closed_records
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
GROUP BY PostTypeId
ORDER BY PostTypeId;
