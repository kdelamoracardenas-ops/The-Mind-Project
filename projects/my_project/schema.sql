/* ==========================================================================
   schema.sql   YOUR TABLES                        (Part 4, Step 3 of the guide)
   The app runs this file first, every time it starts.

   Requirements
     * At least 3 tables, in third normal form.
     * Every table has a primary key:      some_id INTEGER PRIMARY KEY
     * At least 2 foreign keys linking the tables:
           FOREIGN KEY (author_id) REFERENCES authors(author_id)
     * Parent tables first. A table can only point at a table created
       above it.
     * CIS 4720 also: at least one CREATE VIEW and one CREATE TRIGGER,
       added at the bottom of this file in Part 4, Step 12.

   SQLite notes, if you are used to MySQL
     * INTEGER PRIMARY KEY numbers the rows for you. No AUTO_INCREMENT.
     * Use TEXT for words and dates (dates as 'YYYY-MM-DD'), INTEGER for
       whole numbers, REAL for decimals.
     * End every statement with a semicolon.

   Look at projects/library_example/schema.sql for a finished example.
   Write your CREATE TABLE statements below this line.
   ========================================================================== */

CREATE TABLE exercises(
  exercise_id INTEGER PRIMARY KEY,
  exercise_name TEXT,
  exercise_description TEXT,
  exercise_category TEXT,
  duration_minutes INTEGER
);

CREATE Table user_exercises(
  user_exercise_id INTEGER PRIMARY KEY,
  exercise_id INTEGER,
  completion_date TEXT,
  actual_duration_minutes INTEGER,
  FOREIGN KEY (exercise_id) REFERENCES exercises(exercise_id)
);

CREATE TABLE reflection_entries(
  reflection_id INTEGER PRIMARY KEY,
  user_exercise_id INTEGER,
  reflection_text TEXT,
  reflection_date TEXT,
  mood_rating INTEGER,
  FOREIGN KEY (user_exercise_id) REFERENCES user_exercises(user_exercise_id)
);

CREATE VIEW exercise_catalog AS
SELECT exercises.exercise_id, exercises.exercise_name, exercises.exercise_description,exercises.exercise_category, exercises.duration_minutes, user_exercises.completion_date
FROM exercises
LEFT JOIN user_exercises ON exercises.exercise_id = user_exercises.exercise_id;

CREATE TRIGGER check_exercise_name
BEFORE INSERT ON exercises
FOR EACH ROW
WHEN TRIM(NEW.exercise_name) = ''
BEGIN
  SELECT RAISE(ABORT, 'Exercise name cannot be empty');
END;