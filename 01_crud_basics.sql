-- =====================================================================
-- File: 01_crud_basics.sql
-- Topic: INSERT, SELECT, UPDATE, DELETE
-- This file has 5 bugs.
--
-- Rules:
--   * The comment above each query says what it SHOULD do.
--   * Fix the code so it does exactly that. Do not change the comments.
--   * Run 00_setup.sql first to get fresh data.
-- =====================================================================

-- 1. Add a new student: id 11, Nikhil, Hyderabad, CSE, 78 marks, age 22
INSERT INTO students (id, name, city, dept, marks, age)
VALUES (11, 'Nikhil', 'Hyderabad', 'CSE', 78, 22);


-- 2. Add another student: id 12, Priya, Kolkata, ECE, 84 marks, age 20
INSERT INTO students (id, name, city, dept, marks, age)
VALUES (12, 'Priya', 'Kolkata', 'ECE', 84, 20);


-- 3. Show every column for every student
SELECT * FROM students;


-- 4. Nikhil (id 11) was re-evaluated: change his marks to 82
UPDATE students
SET marks = 82
WHERE id = 11;


-- 5. Priya (id 12) left the college: remove ONLY her record
DELETE FROM students
WHERE id = 12;
