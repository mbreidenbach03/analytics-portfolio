-- Student Database Project
-- File: 07_basic_queries.sql
-- Purpose: Perform basic student analysis using SELECT, WHERE, ORDER BY, and LIMIT

-- 1. Display all student information except student_id
SELECT
    first_name,
    last_name,
    major,
    graduation_year,
    gpa
FROM students;


-- 2. Find all students majoring in Computer Science
SELECT
    first_name,
    last_name,
    major,
    gpa
FROM students
WHERE major = 'Computer Science';


-- 3. Find all students with a GPA of at least 3.50
SELECT
    first_name,
    last_name,
    major,
    gpa
FROM students
WHERE gpa >= 3.50;


-- 4. Find students with a GPA of at least 3.50 who graduate in 2027
SELECT
    first_name,
    last_name,
    major,
    graduation_year,
    gpa
FROM students
WHERE gpa >= 3.50
    AND graduation_year = 2027;


-- 5. Sort qualifying 2027 graduates from highest to lowest GPA
SELECT
    first_name,
    last_name,
    major,
    graduation_year,
    gpa
FROM students
WHERE gpa >= 3.50
    AND graduation_year = 2027
ORDER BY gpa DESC;


-- 6. Display the two students with the highest GPAs
SELECT
    first_name,
    last_name,
    gpa
FROM students
ORDER BY gpa DESC
LIMIT 2;