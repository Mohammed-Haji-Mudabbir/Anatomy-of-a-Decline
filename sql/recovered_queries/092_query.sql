-- Recovered SQL statement 92
-- Original execution order preserved.

WITH yearly AS (
    SELECT
        YEAR(CreationDate) AS creation_year,
        CASE
            WHEN Score < 0 THEN 'Negative'
            WHEN Score = 0 THEN 'Zero'
            ELSE 'Positive'
        END AS score_group,
        ROUND(
            100.0 * COUNT(*) FILTER (WHERE AnswerCount > 0)
            / COUNT(*), 2
        ) AS answer_rate
    FROM read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    )
    WHERE PostTypeId = 1
    GROUP BY creation_year, score_group
)
SELECT
    creation_year,
    MAX(answer_rate) FILTER (WHERE score_group = 'Negative') AS negative_rate,
    MAX(answer_rate) FILTER (WHERE score_group = 'Positive') AS positive_rate,
    ROUND(
        MAX(answer_rate) FILTER (WHERE score_group = 'Negative')
        - MAX(answer_rate) FILTER (WHERE score_group = 'Positive'),
        2
    ) AS percentage_point_gap
FROM yearly
GROUP BY creation_year
ORDER BY creation_year;
