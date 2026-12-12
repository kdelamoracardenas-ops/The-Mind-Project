/* stats.sql   HOME PAGE: the numbers across the top      (Part 4, Step 5 of the guide)
   Returns ONE row. Each column becomes one number on the page, and the
   column's alias (the name after AS, in double quotes) is its label.
   Placeholders: none.
   Each number comes from its own small SELECT inside parentheses,
   called a subquery.

   The library version: projects/library_example/queries/stats.sql
   Write your SQL below this comment. */

SELECT 
    (SELECT COUNT(*) FROM user_exercises WHERE completion_date IS NOT NULL) AS "Completed Exercises",
    (SELECT COUNT(*) FROM reflection_entries) AS "Reflections",
    (SELECT AVG(mood_rating) FROM reflection_entries) AS "Average Mood Rating",
    (SELECT COUNT(Distinct exercise_id) FROM user_exercises) AS "Different Exercises Tried";


