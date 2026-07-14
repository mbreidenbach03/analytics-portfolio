-- Student Database Project
-- File: 08_joins_and_aggregates.sql
-- Purpose: Analyze student enrollment data using JOINs and aggregate functions


-- 1. Display each student's name and the courses they are taking
SELECT 
    s.first_name,
    s.last_name,
    c.course_name
FROM students AS s
JOIN enrollments AS e
    ON s.student_id = e.student_id
JOIN courses AS c
    ON e.course_id = c.course_id;


-- 2. Display each course and the number of students enrolled
SELECT 
    c.course_name, 
    COUNT(e.enrollment_id) AS students_enrolled
FROM enrollments AS e
JOIN courses AS c
    ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_name;


-- 3. Display the average GPA for each major from highest to lowest
SELECT 
    s.major, 
    AVG(s.gpa) AS average_gpa
FROM students AS s
GROUP BY s.major
ORDER BY average_gpa DESC;


-- 4. Display courses with at least two enrollments
-- Sort from highest to lowest enrollment
SELECT 
    c.course_name,
    COUNT(e.enrollment_id) AS num_enrollments
FROM enrollments AS e
JOIN courses AS c
    ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_name
HAVING COUNT(e.enrollment_id) >= 2
ORDER BY num_enrollments DESC;


-- 5. Display each department and its average course credits
-- Only include departments with an average above 3 credits
SELECT
    c.department,
    AVG(c.credits) AS avg_credits
FROM courses AS c
GROUP BY c.department
HAVING AVG(c.credits) > 3
ORDER BY avg_credits DESC;


-- 6. Display students enrolled in at least two courses
-- Sort from most courses to fewest
SELECT
    s.first_name,
    s.last_name,
    COUNT(e.enrollment_id) AS num_courses
FROM students AS s
JOIN enrollments AS e
    ON s.student_id = e.student_id
GROUP BY s.student_id, s.first_name, s.last_name
HAVING COUNT(e.enrollment_id) >= 2
ORDER BY num_courses DESC;


-- 7. Display every course and its enrollment count,
-- including courses with zero enrollments
SELECT
    c.course_name,
    COUNT(e.enrollment_id) AS num_enrolled
FROM courses AS c
LEFT JOIN enrollments AS e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY num_enrolled DESC;


-- 8. Display each department and the number of unique students enrolled
SELECT 
    c.department, 
    COUNT(DISTINCT e.student_id) AS students_enrolled
FROM enrollments AS e
JOIN courses AS c
    ON e.course_id = c.course_id
GROUP BY c.department
ORDER BY students_enrolled DESC;


-- 9. Display each graduation year and the highest GPA for that year
-- Only include graduation years with a highest GPA of at least 3.70
SELECT 
    s.graduation_year,
    MAX(s.gpa) AS highest_gpa
FROM students AS s
GROUP BY s.graduation_year
HAVING MAX(s.gpa) >= 3.70
ORDER BY highest_gpa DESC;


-- 10. Display each department, the number of courses offered,
-- and the average credits per course
-- Only include departments offering at least two courses
SELECT 
    c.department,
    COUNT(*) AS num_courses,
    AVG(c.credits) AS avg_credits
FROM courses AS c
GROUP BY c.department
HAVING COUNT(*) >= 2
ORDER BY num_courses DESC;