-- M6: SQL PERFORMANCE OPTIMIZATION
-- Anatomy of a Decline â€” Stack Overflow

-- 1. Indexed date-range query
EXPLAIN (ANALYZE, BUFFERS)
SELECT COUNT(*)
FROM full_core.posts
WHERE creation_date >= '2023-01-01'
  AND creation_date < '2024-01-01';


-- 2. Indexed post-type query
EXPLAIN (ANALYZE, BUFFERS)
SELECT COUNT(*)
FROM full_core.posts
WHERE post_type_id = 1;


-- 3. Indexed owner lookup
EXPLAIN (ANALYZE, BUFFERS)
SELECT COUNT(*)
FROM full_core.posts
WHERE owner_user_id = 1144035;


-- 4. Indexed parent relationship lookup
EXPLAIN (ANALYZE, BUFFERS)
SELECT COUNT(*)
FROM full_core.posts
WHERE parent_id = 218384;


-- 5. Multi-table analytical join
EXPLAIN (ANALYZE, BUFFERS)
SELECT
    u.reputation,
    COUNT(*) AS answer_count,
    ROUND(AVG(p.score), 2) AS average_score
FROM full_core.posts p
JOIN full_core.users u
    ON p.owner_user_id = u.id
WHERE p.post_type_id = 2
GROUP BY u.reputation
ORDER BY answer_count DESC
LIMIT 20;
