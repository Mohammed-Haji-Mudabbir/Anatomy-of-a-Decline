-- Recovered SQL statement 82
-- Original execution order preserved.

SELECT
    YEAR(CreationDate) AS creation_year,
    CASE
        WHEN Score < 0 THEN 'Negative'
        WHEN Score = 0 THEN 'Zero'
        ELSE 'Positive'
    END AS score_group,
    CASE
        WHEN EPOCH(ClosedDate) = 0 THEN 'Epoch timestamp'
        ELSE 'Recorded closure'
    END AS closure_group,
    COUNT(*) AS question_count
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
GROUP BY creation_year, score_group, closure_group
ORDER BY creation_year, score_group, closure_group;
