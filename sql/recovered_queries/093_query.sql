-- Recovered SQL statement 93
-- Original execution order preserved.

SELECT
    CASE
        WHEN Score < 0 THEN 'Negative'
        WHEN Score = 0 THEN 'Zero'
        ELSE 'Positive'
    END AS score_group,
    COUNT(*) AS question_count,
    ROUND(AVG(
        EPOCH(TIMESTAMPTZ '2024-04-02 00:00:00+05:30' - CreationDate) / 86400
    ), 2) AS avg_age_days,
    MEDIAN(
        EPOCH(TIMESTAMPTZ '2024-04-02 00:00:00+05:30' - CreationDate) / 86400
    ) AS median_age_days
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
GROUP BY score_group
ORDER BY score_group;
