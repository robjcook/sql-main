-- 07: LIMIT / OFFSET paging
-- Page 2 of the bookmark list at 5 per page: skip 5 rows, take 5.
-- The tie-breaker on id makes the order deterministic. Without a total
-- order, rows can repeat or vanish between pages.
SELECT id, title, created_at
FROM bookmarks
ORDER BY created_at DESC, id DESC
LIMIT 5 OFFSET 5;
