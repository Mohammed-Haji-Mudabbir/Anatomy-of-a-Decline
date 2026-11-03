-- Recovered SQL statement 60
-- Original execution order preserved.

SELECT
    COUNT(*) AS zero_owner_questions,
    COUNT(*) FILTER (
        WHERE YEAR(ClosedDate) = 1970
    ) AS closed_in_1970,
    COUNT(*) FILTER (
        WHERE YEAR(ClosedDate) > 1970
    ) AS closed_after_1970
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
  AND OwnerUserId = 0;
