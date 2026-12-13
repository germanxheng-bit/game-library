/* detail.sql   DETAIL PAGE: one item, everything about it      (Part 4, Step 7 of the guide)
   Returns ONE row (or none, if the id does not exist). The first column
   after id becomes the page heading; every other column is listed below
   it with its alias as the label.
   Placeholders:  :id   the id of the row that was clicked

   The library version: projects/library_example/queries/detail.sql
   Write your SQL below this comment. */

-- One game with its studio's details and play totals
SELECT g.game_id AS id,
       g.title AS "Game Title",
       s.name AS "Studio",
       s.country AS "Studio Country",
       s.founded_year AS "Studio Founded",
       g.genre AS "Genre",
       g.release_year AS "Release Year",
       g.platform AS "Platform",
       (SELECT COUNT(*) FROM play_sessions p WHERE p.game_id = g.game_id) AS "Times played",
       (SELECT ROUND(SUM(p.hours_played), 2) FROM play_sessions p WHERE p.game_id = g.game_id) AS "Total hours played"
FROM games g
JOIN studios s ON s.studio_id = g.studio_id
WHERE g.game_id = :id;