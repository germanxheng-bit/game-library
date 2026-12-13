/* report.sql   REPORT PAGE: a summary with GROUP BY      (Part 4, Step 10 of the guide)
   Returns one row per group. If the LAST column is a number, the page
   also draws a bar for it, so put the number you want to compare last.
   Placeholders: none.

   The library version: projects/library_example/queries/report.sql
   Write your SQL below this comment. */

-- games and hours played in each genre
SELECT g.genre AS "Genre",
       COUNT(*) AS "Games",
       ROUND(SUM(p.hours_played), 2) AS "Hours played"
FROM games g
LEFT JOIN play_sessions p ON g.game_id = p.game_id
GROUP BY g.genre
ORDER BY SUM(p.hours_played) DESC;