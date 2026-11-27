-- 10: NULL is "unknown", not a value
-- Run each statement and compare. = NULL never matches, even NULL itself.
SELECT NULL = NULL           AS equals_null,   -- NULL (unknown), not true
       NULL IS NULL          AS is_null,       -- true
       NULL IS NOT DISTINCT FROM NULL AS not_distinct; -- true

-- No bookmark columns are nullable yet, so this returns 0 rows either way.
-- It will matter once you add a nullable column in a later phase.
SELECT count(*) AS rows_matching_equals_null FROM bookmarks WHERE title = NULL;
SELECT count(*) AS rows_matching_is_null     FROM bookmarks WHERE title IS NULL;
