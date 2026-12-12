/* report.sql   REPORT PAGE: a summary with GROUP BY      (Part 4, Step 10 of the guide)
   Returns one row per group. If the LAST column is a number, the page
   also draws a bar for it, so put the number you want to compare last.
   Placeholders: none.

   The library version: projects/library_example/queries/report.sql
   Write your SQL below this comment. */

SELECT exercise_category AS "Category", COUNT(*) AS "Number of Exercises", AVG(duration_minutes) AS "Average Duration (minutes)"
FROM exercises
GROUP BY exercise_category
ORDER BY exercise_category DESC;