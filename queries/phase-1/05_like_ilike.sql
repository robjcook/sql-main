-- 05: LIKE vs ILIKE
-- LIKE is case-sensitive; ILIKE (Postgres-specific) is not.
-- % matches any run of characters, _ matches exactly one.
-- Compare the row counts of the two queries.
SELECT title FROM bookmarks WHERE title LIKE  '%documentation%';
SELECT title FROM bookmarks WHERE title ILIKE '%documentation%';
