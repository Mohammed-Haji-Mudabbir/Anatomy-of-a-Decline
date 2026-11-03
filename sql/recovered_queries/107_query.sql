-- Recovered SQL statement 107
-- Original execution order preserved.

SELECT
    YEAR(CreationDate) AS creation_year,
    COUNT(*) AS total_questions,
    COUNT(*) FILTER (WHERE AnswerCount > 0) AS answered_questions,
    COUNT(*) FILTER (WHERE AnswerCount = 0) AS unanswered_questions,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE AnswerCount > 0)
        / COUNT(*), 2
    ) AS answer_coverage_percentage
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
GROUP BY creation_year
ORDER BY creation_year;
