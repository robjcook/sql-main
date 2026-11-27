-- 01: WHERE + ORDER BY + LIMIT
-- The 10 most recently saved bookmarks that haven't been read yet.
SELECT title, url, created_at
FROM bookmarks
WHERE is_read = false
ORDER BY created_at DESC
LIMIT 10;
