-- 09: DISTINCT on a computed expression
-- Which hosts do the bookmarks point at? substring(... from <regex>) returns
-- the first parenthesized group of the match.
SELECT DISTINCT substring(url from 'https?://([^/]+)') AS host
FROM bookmarks
ORDER BY host;
