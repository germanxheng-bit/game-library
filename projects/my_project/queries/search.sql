/* search.sql   SEARCH PAGE: rows that match what the visitor typed      (Part 4, Step 9 of the guide)
   Returns many rows, with a column named id, just like list.sql.
   Placeholders:  :term   the words typed in the search box
   '%' || :term || '%' glues a % on each side of the search words, so
   LIKE finds them anywhere in the text. || is how SQLite joins text
   (MySQL uses CONCAT). In SQLite, LIKE ignores upper and lower case.
   The words go in through the :term placeholder, never pasted into the
   SQL itself. That is what keeps the search safe from SQL injection.

   The library version: projects/library_example/queries/search.sql
   Write your SQL below this comment. */

-- games whose title, studio or genre contains the search words
SELECT g.game_id AS id,
         g.title AS "Title",
         s.name AS "Studio",
         g.genre AS "Genre",
         g.release_year AS "Year",
         g.platform AS "Platform"
FROM games g
JOIN studios s ON s.studio_id = g.studio_id
WHERE g.title LIKE '%' || :term || '%' 
OR s.name LIKE '%' || :term || '%' 
OR g.genre LIKE '%' || :term || '%'
ORDER BY g.title;