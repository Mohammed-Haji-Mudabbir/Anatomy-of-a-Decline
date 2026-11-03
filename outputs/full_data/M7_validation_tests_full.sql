-- M7: SQL TESTING AND VALIDATION
-- Anatomy of a Decline â€” Stack Overflow

-- TEST 1: Primary key uniqueness
SELECT
    'Posts duplicate IDs' AS test,
    COUNT(*) - COUNT(DISTINCT id) AS failures
FROM full_core.posts
UNION ALL
SELECT 'Users duplicate IDs',
    COUNT(*) - COUNT(DISTINCT id)
FROM full_core.users
UNION ALL
SELECT 'PostLinks duplicate IDs',
    COUNT(*) - COUNT(DISTINCT id)
FROM full_core.postlinks;


-- TEST 2: Invalid post types
SELECT
    COUNT(*) AS invalid_post_types
FROM full_core.posts
WHERE post_type_id NOT IN (1, 2, 4, 5, 6, 7, 8);


-- TEST 3: Invalid scores or negative answer counts
SELECT
    COUNT(*) FILTER (WHERE score IS NULL) AS null_scores,
    COUNT(*) FILTER (WHERE answer_count < 0) AS negative_answer_counts
FROM full_core.posts;


-- TEST 4: Answers without parent questions
SELECT
    COUNT(*) AS answers_without_parent
FROM full_core.posts
WHERE post_type_id = 2
  AND parent_id IS NULL;


-- TEST 5: Accepted answer relationship validation
SELECT
    COUNT(*) AS accepted_answers_not_found_in_sample
FROM full_core.posts q
WHERE q.post_type_id = 1
  AND q.accepted_answer_id IS NOT NULL
  AND NOT EXISTS (
      SELECT 1
      FROM full_core.posts a
      WHERE a.id = q.accepted_answer_id
        AND a.post_type_id = 2
  );


-- TEST 6: Date range validation
SELECT
    COUNT(*) AS posts_outside_project_period
FROM full_core.posts
WHERE creation_date < '2015-01-01'
   OR creation_date >= '2024-04-02';


-- TEST 7: Staging-to-core row count reconciliation
SELECT
    'Posts' AS dataset,
    (SELECT COUNT(*) FROM full_staging.posts) AS staging_rows,
    (SELECT COUNT(*) FROM full_core.posts) AS core_rows
UNION ALL
SELECT
    'Users',
    (SELECT COUNT(*) FROM full_staging.users),
    (SELECT COUNT(*) FROM full_core.users)
UNION ALL
SELECT
    'PostLinks',
    (SELECT COUNT(*) FROM full_staging.postlinks),
    (SELECT COUNT(*) FROM full_core.postlinks);


-- TEST 8: Orphaned answers in full dataset
SELECT
    COUNT(*) AS answers_with_missing_parent_in_sample
FROM full_core.posts a
WHERE a.post_type_id = 2
  AND NOT EXISTS (
      SELECT 1
      FROM full_core.posts q
      WHERE q.id = a.parent_id
        AND q.post_type_id = 1
  );

