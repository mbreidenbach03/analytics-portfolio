-- Student Database Project
-- File: 02_create_courses.sql
-- Purpose: Create the courses table for the project

CREATE TABLE courses (
	course_id INT PRIMARY KEY,
	course_name VARCHAR(100) NOT NULL,
	department VARCHAR(50) NOT NULL,
	credits INT NOT NULL CHECK (credits > 0)
);