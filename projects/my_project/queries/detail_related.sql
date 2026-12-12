/* detail_related.sql   DETAIL PAGE: the table under the item      (Part 4, Step 8 of the guide)
   Returns many rows that belong to the item on the detail page, shown as
   a table. Its heading is DETAIL_RELATED_TITLE in settings.py.
   Placeholders:  :id   the same id as detail.sql

   The library version: projects/library_example/queries/detail_related.sql
   Write your SQL below this comment. */

SELECT
   reflection_text AS "Reflection",
   reflection_date AS "Date of Reflection",
   mood_rating AS "Mood Rating"
FROM user_exercises
JOIN reflection_entries ON user_exercises.user_exercise_id = reflection_entries.user_exercise_id
WHERE user_exercises.exercise_id = :id
ORDER BY reflection_date DESC;
