-- Student Database Project
-- File: 03_create_enrollments.sql
-- Purpose: Create the enrollments table for the project

CREATE TABLE enrollments (
	enrollment_id INT PRIMARY KEY,
	student_id INT NOT NULL,
	course_id INT NOT NULL,
	semester VARCHAR(25) NOT NULL,
	grade VARCHAR(2),
	FOREIGN KEY (student_id) REFERENCES students(student_id),
	FOREIGN KEY (course_id) REFERENCES courses(course_id)
);