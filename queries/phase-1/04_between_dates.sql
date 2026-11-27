-- 04: BETWEEN
-- Bookmarks saved during February 2026.
-- BETWEEN is inclusive on both ends, so it works here only because we cast
-- the timestamp down to a date. For timestamps, prefer the half-open form:
--   created_at >= '2026-02-01' AND created_at < '2026-03-01'
-- (BETWEEN '2026-02-01' AND '2026-02-28' would miss most of Feb 28.)
SELECT title, created_at
FROM bookmarks
WHERE created_at::date BETWEEN '2026-02-01' AND '2026-02-28'
ORDER BY created_at;
