-- Recovered SQL statement 84
-- Original execution order preserved.

SELECT
    YEAR(CreationDate) AS creation_year,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE EPOCH(ClosedDate) <> 0 AND Score < 0
        ) / COUNT(*) FILTER (
            WHERE EPOCH(ClosedDate) <> 0
        ), 2
    ) AS closed_negative_pct,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE EPOCH(ClosedDate) = 0 AND Score < 0
        ) / COUNT(*) FILTER (
            WHERE EPOCH(ClosedDate) = 0
        ), 2
    ) AS epoch_negative_pct,
    ROUND(
        (
            COUNT(*) FILTER (
                WHERE EPOCH(ClosedDate) <> 0 AND Score < 0
            ) * 1.0
            / COUNT(*) FILTER (
                WHERE EPOCH(ClosedDate) <> 0
            )
        )
        /
        (
            COUNT(*) FILTER (
                WHERE EPOCH(ClosedDate) = 0 AND Score < 0
            ) * 1.0
            / COUNT(*) FILTER (
                WHERE EPOCH(ClosedDate) = 0
            )
        ), 2
    ) AS negative_score_risk_ratio
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
GROUP BY YEAR(CreationDate)
ORDER BY creation_year;
