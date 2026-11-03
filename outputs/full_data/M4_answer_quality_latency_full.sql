-- M4: ANSWER QUALITY AND RESPONSE LATENCY
-- Anatomy of a Decline â€” Stack Overflow

-- 1. Overall answer quality
SELECT
    COUNT(*) AS total_answers,
    ROUND(AVG(score), 2) AS average_score,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY score) AS median_score,
    COUNT(*) FILTER (WHERE score > 0) AS positive_score_answers,
    COUNT(*) FILTER (WHERE score = 0) AS zero_score_answers,
    COUNT(*) FILTER (WHERE score < 0) AS negative_score_answers
FROM full_core.posts
WHERE post_type_id = 2;


-- 2. Yearly answer quality
SELECT
    EXTRACT(YEAR FROM creation_date)::INT AS year,
    COUNT(*) AS total_answers,
    ROUND(AVG(score), 2) AS average_score,
    ROUND(AVG(CASE WHEN score > 0 THEN 1.0 ELSE 0 END) * 100, 2)
        AS positive_score_percentage,
    ROUND(AVG(CASE WHEN score = 0 THEN 1.0 ELSE 0 END) * 100, 2)
        AS zero_score_percentage
FROM full_core.posts
WHERE post_type_id = 2
GROUP BY 1
ORDER BY 1;


-- 3. Response time from question to first answer
WITH answer_latency AS (
    SELECT
        q.id AS question_id,
        MIN(EXTRACT(EPOCH FROM (a.creation_date - q.creation_date)) / 3600)
            AS first_answer_hours
    FROM full_core.posts q
    JOIN full_core.posts a
        ON a.parent_id = q.id
       AND a.post_type_id = 2
       AND a.creation_date >= q.creation_date
    WHERE q.post_type_id = 1
    GROUP BY q.id
)
SELECT
    COUNT(*) AS answered_questions,
    ROUND(AVG(first_answer_hours)::NUMERIC, 2) AS average_hours,
    ROUND(
        PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY first_answer_hours)::NUMERIC,
        2
    ) AS median_hours
FROM answer_latency;


-- 4. Yearly median response time
WITH answer_latency AS (
    SELECT
        EXTRACT(YEAR FROM q.creation_date)::INT AS year,
        q.id AS question_id,
        MIN(EXTRACT(EPOCH FROM (a.creation_date - q.creation_date)) / 3600)
            AS first_answer_hours
    FROM full_core.posts q
    JOIN full_core.posts a
        ON a.parent_id = q.id
       AND a.post_type_id = 2
       AND a.creation_date >= q.creation_date
    WHERE q.post_type_id = 1
    GROUP BY 1, q.id
)
SELECT
    year,
    COUNT(*) AS answered_questions,
    ROUND(AVG(first_answer_hours)::NUMERIC, 2) AS average_hours,
    ROUND(
        PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY first_answer_hours)::NUMERIC,
        2
    ) AS median_hours
FROM answer_latency
GROUP BY year
ORDER BY year;


-- 5. Accepted answer versus non-accepted answer scores
SELECT
    CASE
        WHEN q.accepted_answer_id = a.id THEN 'Accepted answer'
        ELSE 'Non-accepted answer'
    END AS answer_category,
    COUNT(*) AS answers,
    ROUND(AVG(a.score), 2) AS average_score,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY a.score) AS median_score
FROM full_core.posts a
JOIN full_core.posts q
    ON a.parent_id = q.id
WHERE a.post_type_id = 2
  AND q.post_type_id = 1
GROUP BY 1;
