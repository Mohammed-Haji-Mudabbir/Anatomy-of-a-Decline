-- Recovered SQL statement 66
-- Original execution order preserved.

SELECT
    YEAR(ClosedDate) AS closure_year,
    COUNT(*) AS closed_questions
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
  AND EPOCH(ClosedDate) <> 0
GROUP BY YEAR(ClosedDate)
ORDER BY closure_year;
