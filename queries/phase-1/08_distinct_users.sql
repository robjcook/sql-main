-- 08: DISTINCT
-- Which users have saved an unread bookmark since March 1st? Five bookmarks
-- match, but Frank saved two of them, so DISTINCT collapses the result to
-- one row per user.
SELECT DISTINCT user_id
FROM bookmarks
WHERE is_read = false
  AND created_at >= '2026-03-01'
ORDER BY user_id;
