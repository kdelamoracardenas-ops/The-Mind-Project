/* detail.sql   DETAIL PAGE: one item, everything about it      (Part 4, Step 7 of the guide)
   Returns ONE row (or none, if the id does not exist). The first column
   after id becomes the page heading; every other column is listed below
   it with its alias as the label.
   Placeholders:  :id   the id of the row that was clicked

   The library version: projects/library_example/queries/detail.sql
   Write your SQL below this comment. */

SELECT exercise_id AS id, exercise_name AS "Exercise Name", exercise_category AS "Category", exercise_description AS "Description", duration_minutes AS "Duration (minutes)",
   (Select COUNT(*) FROM user_exercises WHERE exercise_id = exercises.exercise_id) AS "Times Completed"
FROM exercises WHERE exercises.exercise_id = :id;