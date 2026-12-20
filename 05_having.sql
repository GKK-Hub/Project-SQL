-- =====================================================================
-- File: 05_having.sql
-- Topic: GROUP BY with HAVING (filtering groups)
-- This file has 5 bugs.
--
-- Rules:
--   * The comment above each query says what it SHOULD do.
--   * Fix the code so it does exactly that. Do not change the comments.
--   * Run 00_setup.sql first to get fresh data.
-- =====================================================================

-- 1. Show departments that have MORE than 2 students
SELECT dept, COUNT(*) AS total FROM students WHERE COUNT(*) > 2 GROUP BY dept;

-- 2. Show cities where the average marks are ABOVE 75
SELECT city, AVG(marks) AS avg_marks FROM students GROUP BY city HAVING AVG(marks) > 75;

-- 3. Show departments whose highest mark is at least 90
SELECT dept, MAX(marks) AS top_marks FROM students GROUP BY dept HAVING MAX(marks) >= 90;

-- 4. Show departments with total marks above 200, biggest total first
SELECT dept, SUM(marks) AS total_marks FROM students GROUP BY dept ORDER BY total_marks DESC HAVING SUM(marks) > 200;

-- 5. Show cities that have AT LEAST 2 students whose name starts with A
SELECT city, COUNT(*) AS total FROM students WHERE name LIKE 'A%' GROUP BY city HAVING COUNT(*) >= 2;
