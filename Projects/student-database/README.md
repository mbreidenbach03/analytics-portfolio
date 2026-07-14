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