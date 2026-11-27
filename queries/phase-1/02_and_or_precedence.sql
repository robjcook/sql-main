-- 02: AND / OR (and why parentheses matter)
-- Unread bookmarks that are either about Postgres or hosted on go.dev.
-- AND binds tighter than OR: drop the parentheses and this returns read
-- bookmarks too. Try it, then put them back.
SELECT title, url, is_read
FROM bookmarks
WHERE is_read = false
  AND (title ILIKE '%postgres%' OR url LIKE '%go.dev%')
ORDER BY title;
