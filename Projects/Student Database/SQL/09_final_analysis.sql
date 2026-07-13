/*
This is the final part of the student database project.
The goal is to encompass all SQL basic functions, joins, and aggregate functions all in one
This file will contian seven different objectives that are similar to what a manager may ask an analyst to do
*/

-- Task 1
/*
Create a report showing each student's first name, last name, major, and total number of enrolled classes
Include students that are enrolled in zero classes
Sort the results from most amount of classes to least
*/

SELECT 
	s.first_name,
	s.last_name,
	s.major,
	COUNT(e.course_id) AS enrolled_courses
FROM students AS s
LEFT JOIN enrollments AS e
	ON s.student_id = e.student_id
GROUP BY s.student_id, s.first_name, s.last_name, s.major
ORDER BY enrolled_courses DESC;

--Task 2
/*
Create a report that shows each course name, it's department, and the number of unique students in the class
Include all courses, even those with zero students
Only show courses worth at least 3 credit hours
Sort from highest to lowest enrollment
*/

SELECT
	c.course_name,
	c.department,
	COUNT(DISTINCT e.student_id) AS num_enrolled
FROM courses AS c
LEFT JOIN enrollments AS e
	ON c.course_id = e.course_id
WHERE c.credits >= 3
GROUP BY c.course_id, c.course_name, c.department
ORDER BY num_enrolled DESC;

-- Task 3
/*
Create a report showing each major, the number of students in that major, adn the average GPA fro the major
Only include majors with at least 2 students and an average GPA of at least 3.50
Sort on highest to lowest Average GPA
*/

SELECT
	s.major,
	COUNT(s.major) AS num_students,
	AVG(s.gpa) AS avg_gpa
FROM students AS s
GROUP BY s.major
HAVING COUNT(s.major) >= 2 AND AVG(s.gpa) >= 3.50
ORDER BY avg_gpa DESC;


