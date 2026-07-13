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

-- Average gpa for each major and in DESC order
SELECT 
	major, 
	AVG(gpa) as average_gpa
FROM students
GROUP BY major
ORDER BY average_gpa DESC;

-- Each course and the number of enrollments but only with at least 2 enrollments
-- and sort them highest to lowest
SELECT 
	course_name,
	COUNT(*) AS num_enroll
FROM enrollments AS e
JOIN courses AS c
	ON e.course_id = c.course_id
GROUP BY course_name
HAVING COUNT(*) >= 2
ORDER BY COUNT(*) DESC;

-- Each course department and the average number of credits for the courses in that department
-- only including departments with average credits higher than 3 adn sort highest to lowest
SELECT
	department,
	AVG(credits) AS avg_credits
FROM courses
GROUP BY department
HAVING AVG(credits) > 3
ORDER BY avg_credits DESC;

-- Show first, last, and number of courses enrolled. only students in at least 2 classes
-- sort most to fewest

SELECT
	s.first_name,
	s.last_name,
	COUNT(*) AS num_courses
FROM students AS s
JOIN enrollments AS e
	ON s.student_id = e.student_id
GROUP BY s.student_id
HAVING COUNT(*) >= 2
ORDER BY num_courses DESC;

-- Every course and number of students enrolled, including courses with zero
-- sort highest to lowest

SELECT
	c.course_name,
	COUNT(e.enrollment_id) AS num_enrolled
FROM courses AS c
LEFT JOIN enrollments AS e
	ON c.course_id = e.course_id
GROUP BY c.course_name
ORDER BY num_enrolled DESC;

-- Show each course department and the number of unique students enrolled in course sfrom that department
-- sort the departments from highest number of unique enrolled students to lowest number

SELECT 
	c.department, 
	COUNT(DISTINCT e.student_id) AS students_enrolled
FROM enrollments AS e
JOIN courses AS c
	on e.course_id = c.course_id
GROUP BY c.department
ORDER BY students_enrolled DESC;


-- Show each graduation year and the highest GPA for that year
-- Only include GPAs that are at least a 3.70 and sort them highest to lowest

SELECT 
	students.graduation_year,
	MAX(gpa) AS highest_gpa
FROM students
GROUP BY students.graduation_year
HAVING MAX(students.gpa) >= 3.70
ORDER BY highest_gpa DESC;

-- Show each department, the number of courses offered in each department, and the average number of credits per course
-- only include departments with at least two courses and sort the results by number of classes highest to lowest

SELECT 
	courses.department,
	COUNT(courses.department) AS num_classes,
	AVG(courses.credits) AS avg_credits
FROM courses
GROUP BY courses.department
HAVING COUNT(courses.department) >= 2
ORDER BY num_classes DESC;