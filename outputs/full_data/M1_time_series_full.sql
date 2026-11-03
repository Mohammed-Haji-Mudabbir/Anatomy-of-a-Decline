-- M1: TIME SERIES ANALYSIS
-- Anatomy of a Decline â€” Stack Overflow

-- 1. Yearly questions and answers
SELECT
    EXTRACT(YEAR FROM creation_date)::INT AS year,
    COUNT(*) FILTER (WHERE post_type_id = 1) AS questions,
    COUNT(*) FILTER (WHERE post_type_id = 2) AS answers
FROM full_core.posts
WHERE post_type_id IN (1, 2)
GROUP BY 1
ORDER BY 1;


-- 2. Yearly question growth rate
WITH yearly AS (
    SELECT
        EXTRACT(YEAR FROM creation_date)::INT AS year,
        COUNT(*) AS questions
    FROM full_core.posts
    WHERE post_type_id = 1
    GROUP BY 1
)
SELECT
    year,
    questions,
    LAG(questions) OVER (ORDER BY year) AS previous_year,
    ROUND(
        100.0 * (questions - LAG(questions) OVER (ORDER BY year))
        / NULLIF(LAG(questions) OVER (ORDER BY year), 0),
        2
    ) AS growth_percentage
FROM yearly
ORDER BY year;


-- 3. Monthly question trend
SELECT
    DATE_TRUNC('month', creation_date)::DATE AS month,
    COUNT(*) AS questions
FROM full_core.posts
WHERE post_type_id = 1
GROUP BY 1
ORDER BY 1;


-- 4. Yearly answer-to-question ratio
SELECT
    EXTRACT(YEAR FROM creation_date)::INT AS year,
    COUNT(*) FILTER (WHERE post_type_id = 1) AS questions,
    COUNT(*) FILTER (WHERE post_type_id = 2) AS answers,
    ROUND(
        COUNT(*) FILTER (WHERE post_type_id = 2)::NUMERIC
        / NULLIF(COUNT(*) FILTER (WHERE post_type_id = 1), 0),
        3
    ) AS answers_per_question
FROM full_core.posts
WHERE post_type_id IN (1, 2)
GROUP BY 1
ORDER BY 1;


-- 5. Yearly unanswered question share
WITH yearly AS (
    SELECT
        EXTRACT(YEAR FROM creation_date)::INT AS year,
        COUNT(*) AS total_questions,
        COUNT(*) FILTER (WHERE answer_count = 0) AS unanswered_questions
    FROM full_core.posts
    WHERE post_type_id = 1
    GROUP BY 1
)
SELECT
    year,
    total_questions,
    unanswered_questions,
    ROUND(
        100.0 * unanswered_questions / NULLIF(total_questions, 0),
        2
    ) AS unanswered_percentage
FROM yearly
ORDER BY year;
