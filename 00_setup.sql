-- =====================================================================
-- File: 00_setup.sql   (NO BUGS IN THIS FILE - maintainer only)
-- Purpose: creates the practice table and sample data.
-- Run this first, and run it again any time you want to reset the data.
-- Works in MySQL 8 / MariaDB. Also works in SQLite.
-- =====================================================================

DROP TABLE IF EXISTS students;

CREATE TABLE students (
    id     INT PRIMARY KEY,
    name   VARCHAR(50),
    city   VARCHAR(50),
    dept   VARCHAR(20),
    marks  INT,
    age    INT
);

INSERT INTO students (id, name, city, dept, marks, age) VALUES
(1,  'Aarav',  'Pune',      'CSE',   88, 20),
(2,  'Diya',   'Mumbai',    'ECE',   76, 21),
(3,  'Rohan',  'Delhi',     'CSE',   92, 22),
(4,  'Ananya', 'Pune',      'MECH',  65, 20),
(5,  'Kabir',  'Chennai',   'ECE',   81, 23),
(6,  'Ishita', 'Mumbai',    'CSE',   70, 21),
(7,  'Arjun',  'Delhi',     'MECH',  58, 22),
(8,  'Meera',  'Bengaluru', 'CSE',   95, 20),
(9,  'Vivaan', 'Chennai',   'CIVIL', 62, 24),
(10, 'Sara',   'Bengaluru', 'ECE',   89, 21);

SELECT * FROM students;
