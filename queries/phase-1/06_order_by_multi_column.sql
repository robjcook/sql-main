-- 06: ORDER BY with multiple columns and mixed direction
-- Unread first (false sorts before true), then newest first within each group.
SELECT is_read, created_at, title
FROM bookmarks
ORDER BY is_read ASC, created_at DESC;
