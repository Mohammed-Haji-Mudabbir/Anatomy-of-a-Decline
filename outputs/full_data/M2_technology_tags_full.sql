-- M2: TECHNOLOGY AND TAG ANALYSIS

-- 1. Top 30 individual tags
SELECT
    tag,
    COUNT(*) AS question_count
FROM full_core.posts p
CROSS JOIN LATERAL
    REGEXP_SPLIT_TO_TABLE(p.tags, '\|') AS tag
WHERE p.post_type_id = 1
  AND tag <> ''
GROUP BY tag
ORDER BY question_count DESC
LIMIT 30;


-- 2. Python vs JavaScript yearly comparison
SELECT
    EXTRACT(YEAR FROM creation_date)::INT AS year,
    COUNT(*) FILTER (WHERE tags ~ '\|python\|') AS python_questions,
    COUNT(*) FILTER (WHERE tags ~ '\|javascript\|') AS javascript_questions,
    COUNT(*) AS total_questions,
    ROUND(100.0 * COUNT(*) FILTER (WHERE tags ~ '\|python\|')
        / COUNT(*), 2) AS python_share_pct,
    ROUND(100.0 * COUNT(*) FILTER (WHERE tags ~ '\|javascript\|')
        / COUNT(*), 2) AS javascript_share_pct
FROM full_core.posts
WHERE post_type_id = 1
GROUP BY 1
ORDER BY 1;


-- 3. React and TypeScript yearly trends
SELECT
    EXTRACT(YEAR FROM creation_date)::INT AS year,
    COUNT(*) FILTER (WHERE tags ~ '\|reactjs\|') AS react_questions,
    COUNT(*) FILTER (WHERE tags ~ '\|typescript\|') AS typescript_questions
FROM full_core.posts
WHERE post_type_id = 1
GROUP BY 1
ORDER BY 1;


-- 4. Yearly unique technology tags
SELECT
    EXTRACT(YEAR FROM p.creation_date)::INT AS year,
    COUNT(DISTINCT tag) AS unique_tags
FROM full_core.posts p
CROSS JOIN LATERAL
    REGEXP_SPLIT_TO_TABLE(p.tags, '\|') AS tag
WHERE p.post_type_id = 1
  AND tag <> ''
GROUP BY 1
ORDER BY 1;


-- 5. Top 10 tags by year
WITH yearly_tags AS (
    SELECT
        EXTRACT(YEAR FROM p.creation_date)::INT AS year,
        tag,
        COUNT(*) AS question_count
    FROM full_core.posts p
    CROSS JOIN LATERAL
        REGEXP_SPLIT_TO_TABLE(p.tags, '\|') AS tag
    WHERE p.post_type_id = 1
      AND tag <> ''
    GROUP BY 1, 2
),
ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY year ORDER BY question_count DESC
        ) AS rank
    FROM yearly_tags
)
SELECT year, tag, question_count
FROM ranked
WHERE rank <= 10
ORDER BY year, rank;
