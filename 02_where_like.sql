-- =====================================================================
-- File: 02_where_like.sql
-- Topic: SELECT with WHERE and LIKE
-- This file has 5 bugs.
--
-- Rules:
--   * The comment above each query says what it SHOULD do.
--   * Fix the code so it does exactly that. Do not change the comments.
--   * Run 00_setup.sql first to get fresh data.
-- =====================================================================

-- 1. Show all students who live in Pune
SELECT * FROM students WHERE city = 'Pune';

-- 2. Show name and marks of students who scored 80 or more
SELECT name, marks FROM students WHERE marks >=80;

-- 3. Show students whose name STARTS with the letter A
SELECT name FROM students WHERE name LIKE 'A%';

-- 4. Show students whose name ENDS with the letter a
SELECT name FROM students WHERE name LIKE '%a';

-- 5. Show CSE students who live in Delhi
SELECT name, dept, city FROM students WHERE dept = 'CSE' AND city ='Delhi';
