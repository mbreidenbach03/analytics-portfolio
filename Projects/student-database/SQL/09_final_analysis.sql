-- Student Database Project
-- File: 09_final_analysis.sql
-- Purpose: Apply SQL fundamentals, JOINs, aggregate functions,
--          filtering, grouping, and conditional logic to realistic
--          manager-style analysis requests


-- Task 1
/*
Create a report showing each student's first name, last name, major,
and total number of enrolled courses.

Include students enrolled in zero courses.
Sort from most enrolled courses to fewest.
*/
SELECT 
    s.first_name,
    s.last_name,
    s.major,
    COUNT(e.enrollment_id) AS enrolled_courses
FROM students AS s
LEFT JOIN enrollments AS e
    ON s.student_id = e.student_id
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name,
    s.major
ORDER BY enrolled_courses DESC;


-- Task 2
/*
Create a report showing each course name, its department,
and the number of unique students enrolled.

Include courses with zero students.
Only include courses worth at least three credits.
Sort from highest to lowest enrollment.
*/
SELECT
    c.course_name,
    c.department,
    COUNT(DISTINCT e.student_id) AS num_enrolled
FROM courses AS c
LEFT JOIN enrollments AS e
    ON c.course_id = e.course_id
WHERE c.credits >= 3
GROUP BY
    c.course_id,
    c.course_name,
    c.department
ORDER BY num_enrolled DESC;


-- Task 3
/*
Create a report showing each major, the number of students in that major,
and the average GPA for the major.

Only include majors with at least two students
and an average GPA of at least 3.50.
Sort from highest to lowest average GPA.
*/
SELECT
    s.major,
    COUNT(*) AS num_students,
    AVG(s.gpa) AS avg_gpa
FROM students AS s
GROUP BY s.major
HAVING COUNT(*) >= 2
    AND AVG(s.gpa) >= 3.50
ORDER BY avg_gpa DESC;


-- Task 4
/*
Create a report showing each course department,
the number of unique students enrolled,
and the average grade-point value earned in that department.

Only include departments with at least two unique students.
Sort from highest to lowest number of unique students.
*/
SELECT
    c.department,
    COUNT(DISTINCT e.student_id) AS num_students,
    AVG(
        CASE e.grade
            WHEN 'A' THEN 4
            WHEN 'B' THEN 3
            WHEN 'C' THEN 2
            WHEN 'D' THEN 1
            WHEN 'F' THEN 0
        END
    ) AS avg_grade_points
FROM courses AS c
JOIN enrollments AS e
    ON c.course_id = e.course_id
GROUP BY c.department
HAVING COUNT(DISTINCT e.student_id) >= 2
ORDER BY num_students DESC;


-- Task 5
/*
Create a report showing each student's first name, last name,
and average grade-point value across all courses.

Only include students enrolled in at least two courses.
Sort from highest to lowest average grade-point value.
*/
SELECT
    s.first_name,
    s.last_name,
    AVG(
        CASE e.grade
            WHEN 'A' THEN 4
            WHEN 'B' THEN 3
            WHEN 'C' THEN 2
            WHEN 'D' THEN 1
            WHEN 'F' THEN 0
        END
    ) AS avg_grade_points
FROM students AS s
JOIN enrollments AS e
    ON s.student_id = e.student_id
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name
HAVING COUNT(e.enrollment_id) >= 2
ORDER BY avg_grade_points DESC;


-- Task 6
/*
Create a report showing every course department,
the number of courses offered,
and the total number of enrollments across those courses.

Include departments whose courses have zero enrollments.
Sort from highest to lowest total enrollment.
*/
SELECT
    c.department,
    COUNT(DISTINCT c.course_id) AS num_courses,
    COUNT(e.enrollment_id) AS total_enrollments
FROM courses AS c
LEFT JOIN enrollments AS e
    ON c.course_id = e.course_id
GROUP BY c.department
ORDER BY total_enrollments DESC;


-- Task 7
/*
Create a report showing each student's first name, last name, major,
number of enrolled courses, and average grade-point value.

Only include students enrolled in at least two courses
whose average grade-point value is at least 3.0.

Sort first by average grade-point value from highest to lowest,
then by number of enrolled courses from highest to lowest.
*/
SELECT
    s.first_name,
    s.last_name,
    s.major,
    COUNT(e.enrollment_id) AS num_courses_enrolled,
    AVG(
        CASE e.grade
            WHEN 'A' THEN 4
            WHEN 'B' THEN 3
            WHEN 'C' THEN 2
            WHEN 'D' THEN 1
            WHEN 'F' THEN 0
        END
    ) AS avg_grade_points
FROM students AS s
JOIN enrollments AS e
    ON s.student_id = e.student_id
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name,
    s.major
HAVING COUNT(e.enrollment_id) >= 2
    AND AVG(
        CASE e.grade
            WHEN 'A' THEN 4
            WHEN 'B' THEN 3
            WHEN 'C' THEN 2
            WHEN 'D' THEN 1
            WHEN 'F' THEN 0
        END
    ) >= 3.0
ORDER BY
    avg_grade_points DESC,
    num_courses_enrolled DESC;