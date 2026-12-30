USE LoganSQL;
GO

-- SQL Data Analysis
-- Lesson 05: Subqueries & CTE


-- 1. Find students older than the average age
SELECT
    student_id,
    student_name,
    age
FROM students
WHERE age > (
    SELECT AVG(age)
    FROM students
);


-- 2. Find students in selected departments
SELECT
    student_name,
    major
FROM students
WHERE department_id IN (
    SELECT department_id
    FROM departments
    WHERE department_name IN (
        'Computer Science',
        'Data Science'
    )
);


-- 3. Find students older than average age using CTE

WITH AverageAge AS (
    SELECT AVG(age) AS avg_age
    FROM students
)
SELECT
    student_name,
    age
FROM students
CROSS JOIN AverageAge
WHERE age > avg_age;


-- 4. Count students in each major using CTE

WITH MajorCount AS (
    SELECT
        major,
        COUNT(*) AS total_students
    FROM students
    GROUP BY major
)
SELECT
    major,
    total_students
FROM MajorCount
ORDER BY total_students DESC;
