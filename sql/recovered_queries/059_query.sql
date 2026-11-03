-- Recovered SQL statement 59
-- Original execution order preserved.

SELECT
    YEAR(CreationDate) AS question_year,
    COUNT(*) AS zero_owner_questions,
    COUNT(ClosedDate) AS questions_with_closed_date,
    MIN(ClosedDate) AS first_closed_date,
    MAX(ClosedDate) AS last_closed_date
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
  AND OwnerUserId = 0
GROUP BY YEAR(CreationDate)
ORDER BY question_year;
