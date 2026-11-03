-- M5: DUPLICATE QUESTION ANALYSIS
-- Anatomy of a Decline â€” Stack Overflow

-- 1. Duplicate link distribution
SELECT
    link_type_id,
    COUNT(*) AS total_links
FROM full_core.postlinks
GROUP BY link_type_id
ORDER BY total_links DESC;


-- 2. Duplicate questions by year
SELECT
    EXTRACT(YEAR FROM creation_date)::INT AS year,
    COUNT(*) AS duplicate_links
FROM full_core.postlinks
WHERE link_type_id = 3
GROUP BY 1
ORDER BY 1;


-- 3. Questions receiving duplicate links
SELECT
    COUNT(DISTINCT post_id) AS questions_marked_as_duplicate,
    COUNT(DISTINCT related_post_id) AS linked_original_questions
FROM full_core.postlinks
WHERE link_type_id = 3;


-- 4. Most frequently linked original questions
SELECT
    related_post_id AS original_question_id,
    COUNT(*) AS duplicate_count
FROM full_core.postlinks
WHERE link_type_id = 3
GROUP BY related_post_id
ORDER BY duplicate_count DESC
LIMIT 20;


-- 5. Duplicate link direction and relationship validation
SELECT
    COUNT(*) AS total_duplicate_links,
    COUNT(*) FILTER (WHERE post_id = related_post_id) AS self_links,
    COUNT(*) FILTER (WHERE post_id IS NULL) AS missing_post_ids,
    COUNT(*) FILTER (WHERE related_post_id IS NULL) AS missing_related_ids
FROM full_core.postlinks
WHERE link_type_id = 3;
