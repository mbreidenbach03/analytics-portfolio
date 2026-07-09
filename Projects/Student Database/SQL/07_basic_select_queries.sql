/*
Basic Selct queries
- First we selected all columns minus the student_id
- Found all students who were of the computer science major
- Found all students with GPA higher than a 3.50
- Found all students with at least a 3.50 gpa and graduating in 2027
- Ordered the previous query from highest to lowest gpa
- Display top 2 students based on GPA
*/

SELECT first_name, last_name, major, graduation_year, gpa FROM students;

SELECT first_name, last_name, major, gpa FROM students
WHERE major = 'Computer Science';

SELECT first_name, last_name, major, gpa FROM students
WHERE gpa >= 3.50;

SELECT first_name, last_name, major, graduation_year, gpa FROM students
WHERE gpa >= 3.50 AND graduation_year = 2027;

--FORMATTING FIX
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

-- Top 2 highest GPAs
SELECT 
	first_name, 
	last_name 
FROM students
ORDER BY gpa DESC
LIMIT 2;
