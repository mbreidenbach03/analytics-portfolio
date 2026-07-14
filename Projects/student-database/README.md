# Student Database Management & Analysis

## Project Overview

This project demonstrates the design, creation, and analysis of a relational student database using PostgreSQL and SQL.

The database stores information about students, courses, and enrollments. It was designed to practice relational database concepts and answer realistic analysis requests involving student performance, course enrollment, academic departments, and grade-point averages.

The project progresses from database creation and basic SQL queries to multi-table joins, aggregate analysis, conditional logic, and seven final manager-style analysis challenges.

## Database Structure

The database consists of three related tables:

### Students

Stores information about each student, including:

- Student ID
- First name
- Last name
- Major
- Graduation year
- GPA

### Courses

Stores information about each course, including:

- Course ID
- Course name
- Department
- Number of credits

### Enrollments

Connects students to courses and stores:

- Enrollment ID
- Student ID
- Course ID
- Semester
- Grade

The `enrollments` table connects the `students` and `courses` tables through foreign-key relationships.

## Database Relationships

- One student can have multiple enrollment records.
- One course can have multiple enrollment records.
- The `enrollments` table creates a many-to-many relationship between students and courses.

## Tools Used

- PostgreSQL
- SQL
- pgAdmin
- Visual Studio Code
- Git
- GitHub

## SQL Skills Demonstrated

This project demonstrates the use of:

- Relational database design
- Primary and foreign keys
- `NOT NULL` constraints
- `CHECK` constraints
- `SELECT`
- `WHERE`
- `ORDER BY`
- `LIMIT`
- `JOIN`
- `LEFT JOIN`
- `COUNT`
- `COUNT(DISTINCT ...)`
- `AVG`
- `MAX`
- `GROUP BY`
- `HAVING`
- `CASE`
- Multi-table queries
- Aggregate filtering
- Multi-level sorting

## Project Files

The SQL files are organized in the order needed to create, populate, and analyze the database:

1. `01_create_students.sql` — Creates the students table.
2. `02_create_courses.sql` — Creates the courses table.
3. `03_create_enrollments.sql` — Creates the enrollments table and establishes foreign-key relationships.
4. `04_insert_students.sql` — Inserts student records.
5. `05_insert_courses.sql` — Inserts course records.
6. `06_insert_enrollments.sql` — Inserts enrollment records connecting students and courses.
7. `07_basic_queries.sql` — Demonstrates basic filtering, sorting, and limiting.
8. `08_joins_and_aggregates.sql` — Uses joins and aggregate functions to analyze the database.
9. `09_final_analysis.sql` — Contains seven manager-style analytical challenges combining the major SQL concepts used throughout the project.

## Example Analysis Questions

The project answers questions such as:

- Which students have the highest GPAs?
- How many courses is each student enrolled in?
- Which courses have the highest enrollment?
- Which courses have zero enrollments?
- How many unique students are enrolled in each department?
- What is the average GPA for each major?
- What is the average grade-point value earned within each course department?
- Which students are enrolled in at least two courses and maintain an average grade-point value of at least 3.0?

## Final Analysis Challenges

The final phase of the project consists of seven manager-style analysis requests designed to combine multiple SQL concepts within a single query.

These challenges required decisions involving:

- Choosing the appropriate tables.
- Determining whether to use `JOIN` or `LEFT JOIN`.
- Selecting the correct columns to count.
- Distinguishing between total records and unique entities.
- Using `WHERE` versus `HAVING`.
- Converting letter grades into numeric grade-point values using `CASE`.
- Combining multiple aggregate conditions.
- Sorting results by multiple metrics.

## Example Final Analysis Query

The following query identifies students enrolled in at least two courses who maintain an average grade-point value of at least 3.0:

```sql
SELECT
    s.first_name,
    s.last_name,
    s.major,
    COUNT(e.enrollment_id) AS num_courses_enrolled,
    AVG(
        CASE e.grade
            WHEN 'A' THEN 4
            WHEN 'B' THEN 3
            WHEN 'C' THEN 2
            WHEN 'D' THEN 1
            WHEN 'F' THEN 0
        END
    ) AS avg_grade_points
FROM students AS s
JOIN enrollments AS e
    ON s.student_id = e.student_id
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name,
    s.major
HAVING COUNT(e.enrollment_id) >= 2
    AND AVG(
        CASE e.grade
            WHEN 'A' THEN 4
            WHEN 'B' THEN 3
            WHEN 'C' THEN 2
            WHEN 'D' THEN 1
            WHEN 'F' THEN 0
        END
    ) >= 3.0
ORDER BY
    avg_grade_points DESC,
    num_courses_enrolled DESC;
```

## How to Run the Project

1. Create a PostgreSQL database.
2. Run the SQL files in numerical order to create and populate the database:
   - `01_create_students.sql`
   - `02_create_courses.sql`
   - `03_create_enrollments.sql`
   - `04_insert_students.sql`
   - `05_insert_courses.sql`
   - `06_insert_enrollments.sql`
3. Run the analysis files individually to explore the results:
   - `07_basic_queries.sql`
   - `08_joins_and_aggregates.sql`
   - `09_final_analysis.sql`

## Key Takeaways

Through this project, I developed experience designing a relational database, connecting tables through primary and foreign keys, and using SQL to answer increasingly complex analytical questions.

The project strengthened my understanding of joins, aggregate functions, grouping, filtering, conditional logic, and the importance of selecting the correct records and columns when answering business-style questions.