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



