-- Optional: add 1,000 synthetic bookmarks with generate_series.
-- Useful for seeing LIMIT/OFFSET behave on a bigger table, and later for
-- EXPLAIN experiments (Phase 6). Re-running adds another 1,000.
INSERT INTO bookmarks (user_id, title, url, is_read, created_at)
SELECT
    1 + (g % 6),                                             -- spread over users 1..6
    'Synthetic bookmark #' || g,
    'https://example.com/post/' || g,
    (g % 3 = 0),                                             -- every third one is read
    '2026-05-01 00:00:00+00'::timestamptz + (g || ' minutes')::interval
FROM generate_series(1, 1000) AS g;
