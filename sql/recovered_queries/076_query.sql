-- Recovered SQL statement 76
-- Original execution order preserved.

SELECT
    CASE
        WHEN EPOCH(ClosedDate) = 0 THEN 'Epoch timestamp'
        ELSE 'Recorded closure date'
    END AS closure_field_status,
    COUNT(*) AS question_count,
    ROUND(AVG(AnswerCount), 2) AS avg_answers,
    MEDIAN(AnswerCount) AS median_answers,
    ROUND(AVG(Score), 2) AS avg_score,
    MEDIAN(Score) AS median_score
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
GROUP BY closure_field_status;
