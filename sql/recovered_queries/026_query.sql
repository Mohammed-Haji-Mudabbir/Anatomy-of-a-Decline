-- Recovered SQL statement 26
-- Original execution order preserved.

SELECT COUNT(*) AS orphaned_postlinks
FROM read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/postlinks.parquet'
) pl
ANTI JOIN read_parquet(
'D:/Data Analytics/Sql Practice/Anatomy of a Decline Project/data/raw/posts/*.parquet'
) p
ON pl.PostId = p.Id;
