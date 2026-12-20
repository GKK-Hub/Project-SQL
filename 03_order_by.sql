-- =====================================================================
-- File: 03_order_by.sql
-- Topic: ORDER BY with ASC and DESC
-- This file has 5 bugs.
--
-- Rules:
--   * The comment above each query says what it SHOULD do.
--   * Fix the code so it does exactly that. Do not change the comments.
--   * Run 00_setup.sql first to get fresh data.
-- =====================================================================

-- 1. List all students, highest marks first
SELECT name, marks FROM students ORDER marks DESC;

-- 2. List all students alphabetically by name (A to Z)
SELECT name, city FROM students ORDER BY name DESC;

-- 3. List all students, youngest first
SELECT name, age FROM students ORDER BY age ASCENDING;

-- 4. List only CSE students, highest marks first
SELECT name, marks FROM students ORDER BY marks DESC WHERE dept = 'CSE';

-- 5. Sort by department (A to Z), and inside each department by marks (high to low)
SELECT name, dept, marks FROM students ORDER BY dept ASC marks DESC;
