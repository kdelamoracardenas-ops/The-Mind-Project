/* list.sql   BROWSE PAGE: every item in a table      (Part 4, Step 6 of the guide)
   Returns many rows. Must include a column named id: the page hides it
   and uses it to link each row to its detail page. Every other column
   is shown, with its alias as the column heading.
   Placeholders: none.

   The library version: projects/library_example/queries/list.sql
   Write your SQL below this comment. */

--Select exercise_id AS id, exercise_name AS "Exercise Name", exercise_category AS "Category", exercise_description AS "Description", duration_minutes AS "Duration (minutes)",
  -- (Select COUNT(*) FROM user_exercises WHERE exercise_id = exercises.exercise_id AND completion_date IS NOT NULL) AS "Times Completed"
--FROM exercises ORDER by exercise_name;

Select exercise_id AS id, exercise_name AS "Exercise Name", exercise_category AS "Category", exercise_description AS "Description", duration_minutes AS "Duration (minutes)"
FROM exercise_catalog
ORDER by exercise_name;
