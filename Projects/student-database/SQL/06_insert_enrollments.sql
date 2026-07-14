-- Student Database Project
-- File: 06_insert_enrollments.sql
-- Purpose: Insert enrollment records into the enrollments table

INSERT INTO enrollments (
    enrollment_id, 
    student_id, 
    course_id, 
    semester, 
    grade
)
VALUES
(201, 1, 101, 'Fall 2026', 'A'),
(202, 1, 105, 'Fall 2026', 'A'),
(203, 1, 104, 'Fall 2026', 'B'),

(204, 2, 103, 'Fall 2026', 'B'),
(205, 2, 102, 'Fall 2026', 'B'),

(206, 3, 102, 'Fall 2026', 'A'),
(207, 3, 105, 'Fall 2026', 'B'),

(208, 4, 104, 'Fall 2026', 'A'),
(209, 4, 103, 'Fall 2026', 'B'),

(210, 5, 101, 'Fall 2026', 'B'),
(211, 5, 105, 'Fall 2026', 'A'),

(212, 6, 103, 'Fall 2026', 'A'),
(213, 6, 102, 'Fall 2026', 'B'),

(214, 7, 102, 'Fall 2026', 'B'),
(215, 7, 105, 'Fall 2026', 'B'),

(216, 8, 104, 'Fall 2026', 'A'),
(217, 8, 103, 'Fall 2026', 'B'),

(218, 9, 101, 'Fall 2026', 'A'),
(219, 9, 105, 'Fall 2026', 'A'),

(220, 10, 103, 'Fall 2026', 'C'),

(221, 11, 102, 'Fall 2026', 'A'),
(222, 11, 105, 'Fall 2026', 'A');