/*
- Learning how to join tables 
*/

-- JOINs three tables to display students names and classes they are taking
SELECT 
	first_name,
	last_name,
	course_name
FROM students AS t1
JOIN enrollments AS t2
	ON t1.student_id = t2.student_id
JOIN courses AS t3
	ON t2.course_id = t3.course_id;

-- Displays classes and hwo many students are enrolled in each
SELECT 
	c.course_name, 
	COUNT(*) AS students_enrolled
FROM enrollments AS e
JOIN courses AS c
	ON e.course_id = c.course_id
GROUP BY c.course_name;