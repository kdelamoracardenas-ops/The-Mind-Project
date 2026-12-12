/* ==========================================================================
   seed.sql   YOUR SAMPLE ROWS                     (Part 4, Step 4 of the guide)
   The app runs this right after schema.sql, every time it starts. This is
   the data your site shows, so make it realistic.

   Requirements
     * At least 10 rows in every table.
     * Parent rows first: a row must exist before a foreign key points at it.
     * Text and dates go in single quotes: 'Ana Lopez', '2026-03-15'.
       Numbers and NULL do not.
     * A name with an apostrophe doubles it: 'O''Brien'.

   One INSERT can add many rows, separated by commas:
       INSERT INTO authors (author_id, name) VALUES
           (1, 'Jane Austen'),
           (2, 'Mary Shelley');

   Look at projects/library_example/seed.sql for a finished example.
   Write your INSERT statements below this line.
   ========================================================================== */

INSERT INTO exercises (exercise_id, exercise_name, exercise_description, exercise_category, duration_minutes) VALUES
           (1, 'Guided Meditation', 'A guided mindfulness practice that encourages, relaxation, awareness, and stress management', 'Meditation', 10),
           (2, 'Gratitude Journaling', 'A practice reflecting on things you are grateful for to cultivate a positive mindset', 'Emotional Wellness', 15),
           (3, 'Qigong', 'A form of exercise that combines movement, meditation, and breathing techniques', 'Meditation', 20),
           (4, 'Tai Chi', 'A form of exercise that combines slow, flowing movements with deep breathing and meditation', 'Meditation', 25),
           (5, 'Yoga', 'A form of exercise that combines physical postures, breathing techniques, and meditation', 'Flexibility', 30),
           (6, 'Weight training', 'A form of exercise that uses weights to build muscle strength and endurance', 'Strength', 45),
           (7, 'Affirmation Practice', 'A practice of repeating positive statements to build self-confidence and self-esteem', 'Emotional Wellness', 15),
           (8, 'Sound Meditation', 'A form of meditation that uses sound vibrations to promote relaxation and well-being', 'Meditation', 20),
           (9, 'Mobility/Stretching', 'A combination of dynamic movement designed to improve flexibility, range of motion, and reduce muscle stiffness', 'Flexibility', 15),
           (10, 'Cardio', 'A form of exercise that increases heart rate and improves cardiovascular health', 'Endurance', 30);
          
INSERT INTO user_exercises (user_exercise_id, exercise_id, completion_date, actual_duration_minutes) VALUES
           (1, 2, '2026-01-05', 10),
           (2, 3, '2026-01-08', 15),
           (3, 9, '2026-01-12', 20),
           (4, 8, '2026-02-01', 25),
           (5, 7, '2026-02-03', 30),
           (6, 6, '2026-02-15', 45),
           (7, 7, '2026-03-02', 15),
           (8, 1, '2026-03-10', 20),
           (9, 4, '2026-03-15', 15),
           (10, 10,'2026-03-20', 30);

INSERT INTO reflection_entries (reflection_id, user_exercise_id, reflection_text, reflection_date, mood_rating) VALUES
           (1, 2, 'I felt a sense of calm and gratitude after journaling.', '2026-01-05', 2),
           (2, 3, 'Qigong helped me feel more centered and focused.', '2026-01-08', 5),
           (3, 9, 'Stretching improved my flexibility and reduced tension.', '2026-01-12', 4),
           (4, 8, 'Sound meditation was soothing and helped me relax.', '2026-02-01', 5),
           (5, 7, 'Affirmations boosted my confidence and positivity.', '2026-02-03', 4),
           (6, 6, 'Weight training was challenging but rewarding.', '2026-02-15', 5),
           (7, 7, 'Affirmation practice helped me stay motivated.', '2026-03-02', 4),
           (8, 1, 'Guided meditation brought a sense of peace and clarity.', '2026-03-10', 5),
           (9, 4, 'Tai Chi improved my balance and coordination.', '2026-03-15', 4),
           (10,10,'Cardio left me feeling energized and accomplished.', '2026-03-20', 5);