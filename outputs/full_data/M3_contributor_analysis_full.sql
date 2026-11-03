-- M3: CONTRIBUTOR ANALYSIS
-- Anatomy of a Decline â€” Stack Overflow

-- 1. Top 20 contributors by total answers
SELECT
    owner_user_id,
    COUNT(*) AS total_answers,
    SUM(score) AS total_score,
    ROUND(AVG(score), 2) AS average_score
FROM full_core.posts
WHERE post_type_id = 2
  AND owner_user_id IS NOT NULL
GROUP BY owner_user_id
ORDER BY total_answers DESC
LIMIT 20;


-- 2. Yearly active contributors
SELECT
    EXTRACT(YEAR FROM creation_date)::INT AS year,
    COUNT(DISTINCT owner_user_id) AS unique_contributors
FROM full_core.posts
WHERE owner_user_id IS NOT NULL
  AND post_type_id IN (1, 2)
GROUP BY 1
ORDER BY 1;


-- 3. New users joining Stack Overflow each year
SELECT
    EXTRACT(YEAR FROM creation_date)::INT AS year,
    COUNT(*) AS new_users,
    ROUND(AVG(reputation), 2) AS average_reputation
FROM full_core.users
GROUP BY 1
ORDER BY 1;


-- 4. Contributor activity by reputation group
SELECT
    CASE
        WHEN u.reputation < 100 THEN 'Below 100'
        WHEN u.reputation < 1000 THEN '100-999'
        WHEN u.reputation < 10000 THEN '1,000-9,999'
        WHEN u.reputation < 50000 THEN '10,000-49,999'
        ELSE '50,000+'
    END AS reputation_group,
    COUNT(DISTINCT p.owner_user_id) AS contributors,
    COUNT(*) AS total_answers,
    ROUND(AVG(p.score), 2) AS average_answer_score
FROM full_core.posts p
JOIN full_core.users u
    ON p.owner_user_id = u.id
WHERE p.post_type_id = 2
GROUP BY 1
ORDER BY MIN(u.reputation);



