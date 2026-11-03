-- Recovered SQL statement 102
-- Original execution order preserved.

SELECT
    YEAR(CreationDate) AS creation_year,
    COUNT(*) AS total_questions,
    ROUND(
        100.0 * (
            COUNT(*)::DOUBLE /
            FIRST_VALUE(COUNT(*)) OVER (ORDER BY YEAR(CreationDate))
            - 1
        ), 2
    ) AS change_from_2015_percentage
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
)
WHERE PostTypeId = 1
GROUP BY creation_year
ORDER BY creation_year;
