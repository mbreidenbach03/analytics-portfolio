-- Student Database Project
-- File: 01_create_tables.sql
-- Purpose: Create the tables for the project

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    major VARCHAR(100),
    graduation_year INT,
    gpa DECIMAL(3,2)
);
