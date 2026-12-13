/* list.sql   BROWSE PAGE: every item in a table      (Part 4, Step 6 of the guide)
   Returns many rows. Must include a column named id: the page hides it
   and uses it to link each row to its detail page. Every other column
   is shown, with its alias as the column heading.
   Placeholders: none.

   The library version: projects/library_example/queries/list.sql
   Write your SQL below this comment. */

-- every game with its studio name, newest first.
SELECT g.game_id AS id,
         g.title AS "Title",
         s.name AS "Studio",
         g.genre AS "Genre",
         g.release_year AS "Year",
         g.platform AS "Platform"
FROM games g
JOIN studios s ON g.studio_id = s.studio_id
ORDER BY g.release_year DESC, g.title;