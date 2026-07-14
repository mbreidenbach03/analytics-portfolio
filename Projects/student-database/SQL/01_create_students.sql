-- Student Database Project
-- File: 01_create_students.sql
-- Purpose: Create the students table for the project

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    major VARCHAR(100) NOT NULL,
    graduation_year INT NOT NULL,
    gpa DECIMAL(3,2)
);
