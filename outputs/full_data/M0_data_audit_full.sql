-- M0: DATA QUALITY AUDIT
-- Project: Anatomy of a Decline â€” Stack Overflow

-- 1. Overall dataset summary
SELECT
    'Posts' AS dataset,
    COUNT(*) AS total_rows,
    MIN(creation_date)::DATE AS first_date,
    MAX(creation_date)::DATE AS last_date
FROM full_core.posts

UNION ALL

SELECT
    'Users',
    COUNT(*),
    MIN(creation_date)::DATE,
    MAX(creation_date)::DATE
FROM full_core.users

UNION ALL

SELECT
    'PostLinks',
    COUNT(*),
    MIN(creation_date)::DATE,
    MAX(creation_date)::DATE
FROM full_core.postlinks;


-- 2. Post type distribution
SELECT
    post_type_id,
    COUNT(*) AS total_posts,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM full_core.posts
GROUP BY post_type_id
ORDER BY total_posts DESC;


-- 3. Yearly post volume
SELECT
    EXTRACT(YEAR FROM creation_date)::INT AS year,
    COUNT(*) AS total_posts
FROM full_core.posts
GROUP BY 1
ORDER BY 1;


-- 4. Missing critical values
SELECT
    COUNT(*) FILTER (WHERE owner_user_id IS NULL) AS missing_owner,
    COUNT(*) FILTER (WHERE tags IS NULL OR BTRIM(tags) = '') AS missing_tags,
    COUNT(*) FILTER (WHERE post_type_id IS NULL) AS missing_post_type,
    COUNT(*) FILTER (WHERE score IS NULL) AS missing_score
FROM full_core.posts;


-- 5. Answer relationship validation
SELECT
    COUNT(*) AS total_answers,
    COUNT(*) FILTER (WHERE parent_id IS NULL) AS answers_without_parent,
    COUNT(*) FILTER (WHERE parent_id IS NOT NULL) AS answers_with_parent
FROM full_core.posts
WHERE post_type_id = 2;


-- 6. Duplicate question relationship check
SELECT
    COUNT(*) AS total_postlinks,
    COUNT(*) FILTER (WHERE link_type_id = 3) AS duplicate_links,
    COUNT(*) FILTER (WHERE link_type_id <> 3) AS other_links
FROM full_core.postlinks;
