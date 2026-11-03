-- Recovered SQL statement 69
-- Original execution order preserved.

SELECT
    CASE
        WHEN days_to_close < 1 THEN 'Under 1 day'
        WHEN days_to_close < 7 THEN '1â€“7 days'
        WHEN days_to_close < 30 THEN '7â€“30 days'
        WHEN days_to_close < 90 THEN '30â€“90 days'
        WHEN days_to_close < 365 THEN '90â€“365 days'
        ELSE 'Over 1 year'
    END AS closure_bucket,
    COUNT(*) AS question_count,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2
    ) AS percentage
FROM (
    SELECT
        EPOCH(ClosedDate - CreationDate) / 86400 AS days_to_close
    FROM read_parquet(
    'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
    )
    WHERE PostTypeId = 1
      AND EPOCH(ClosedDate) <> 0
) t
GROUP BY closure_bucket
ORDER BY
    CASE closure_bucket
        WHEN 'Under 1 day' THEN 1
        WHEN '1â€“7 days' THEN 2
        WHEN '7â€“30 days' THEN 3
        WHEN '30â€“90 days' THEN 4
        WHEN '90â€“365 days' THEN 5
        ELSE 6
    END;
