-- Recovered SQL statement 78
-- Original execution order preserved.

SELECT
    YEAR(ClosedDate) AS closure_year,
    COUNT(*) AS closed_questions,
    ROUND(AVG(Score), 2) AS avg_score,
    MEDIAN(Score) AS median_score,
    ROUND(AVG(ViewCount), 2) AS avg_views,
    MEDIAN(ViewCount) AS median_views
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
  AND EPOCH(ClosedDate) <> 0
GROUP BY YEAR(ClosedDate)
ORDER BY closure_year;
