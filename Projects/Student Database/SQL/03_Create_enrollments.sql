CREATE TABLE enrollments (
	enrollment_id INT PRIMARY KEY,
	student_id INT,
	course_id INT,
	semester VARCHAR(15),
	grade VARCHAR(2),
	FOREIGN KEY (student_id) REFERENCES students(student_id),
	FOREIGN KEY (course_id) REFERENCES courses(course_id)
);