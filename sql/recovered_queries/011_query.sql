-- Recovered SQL statement 11
-- Original execution order preserved.

COPY (
    SELECT *
    FROM read_parquet(
        'https://datasets-documentation.s3.eu-west-3.amazonaws.com/stackoverflow/parquet/postlinks.parquet'
    )
)
TO 'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/postlinks.parquet'
(FORMAT PARQUET);
