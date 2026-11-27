-- 03: IN
-- Everything saved by Alice (1), Carol (3), or Erin (5).
-- Equivalent to user_id = 1 OR user_id = 3 OR user_id = 5, easier to read.
SELECT user_id, title
FROM bookmarks
WHERE user_id IN (1, 3, 5)
ORDER BY user_id, title;
