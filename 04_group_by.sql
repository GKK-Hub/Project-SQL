-- =====================================================================
-- File: 04_group_by.sql
-- Topic: GROUP BY with COUNT, SUM, AVG, MAX
-- This file has 5 bugs.
--
-- Rules:
--   * The comment above each query says what it SHOULD do.
--   * Fix the code so it does exactly that. Do not change the comments.
--   * Run 00_setup.sql first to get fresh data.
-- =====================================================================

-- 1. Show how many students are in each department
SELECT dept, COUNT(*) AS total FROM students GROUP BY dept;

-- 2. Show the average marks for each city
SELECT city, AVG(marks) AS avg_marks FROM students GROUP BY city;

-- 3. Show ONLY the department and the highest marks in that department
SELECT dept, MAX(marks) AS top_marks FROM students GROUP BY dept;

-- 4. Show total marks for each department, biggest total first
SELECT dept, SUM(marks) AS total_marks FROM students GROUP BY dept ORDER BY total_marks DESC;

-- 5. Count students in each city, but only count students older than 20
SELECT city, COUNT(*) AS total FROM students GROUP BY city HAVING age > 20;
