/* stats.sql   HOME PAGE: the numbers across the top      (Part 4, Step 5 of the guide)
   Returns ONE row. Each column becomes one number on the page, and the
   column's alias (the name after AS, in double quotes) is its label.
   Placeholders: none.
   Each number comes from its own small SELECT inside parentheses,
   called a subquery.

   The library version: projects/library_example/queries/stats.sql
   Write your SQL below this comment. */

-- The numbers for the home page: studios, games, hours played, and average hours played per session.
SELECT
    (SELECT COUNT(*) FROM studios) AS "Studios",
    (SELECT COUNT(*) FROM games) AS "Games",
    (SELECT ROUND(SUM(hours_played), 2) FROM play_sessions) AS "Hours Played",
    (SELECT ROUND(AVG(hours_played), 2) FROM play_sessions) AS "Average Hours Played";