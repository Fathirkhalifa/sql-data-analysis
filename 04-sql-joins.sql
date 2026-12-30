USE LoganSQL;
GO

SELECT
    student_id,
    student_name,
    major,
    age,
    department_id
FROM students;

-- Create departments table
IF OBJECT_ID('dbo.departments', 'U') IS NULL
BEGIN
    CREATE TABLE departments (
        department_id INT PRIMARY KEY,
        department_name VARCHAR(100)
    );
END;
GO

-- Insert department data
IF NOT EXISTS (SELECT 1 FROM departments WHERE department_id = 1)
    INSERT INTO departments VALUES (1, 'Computer Science');

IF NOT EXISTS (SELECT 1 FROM departments WHERE department_id = 2)
    INSERT INTO departments VALUES (2, 'Information Systems');

IF NOT EXISTS (SELECT 1 FROM departments WHERE department_id = 3)
    INSERT INTO departments VALUES (3, 'Civil Engineering');

IF NOT EXISTS (SELECT 1 FROM departments WHERE department_id = 4)
    INSERT INTO departments VALUES (4, 'Law');
GO

SELECT * FROM departments;

-- 1. INNER JOIN students and departments
SELECT
    students.student_id,
    students.student_name,
    departments.department_name
FROM students
INNER JOIN departments
    ON students.department_id = departments.department_id;

-- 2. LEFT JOIN
SELECT
    students.student_id,
    students.student_name,
    departments.department_name
FROM students
LEFT JOIN departments
    ON students.department_id = departments.department_id;

-- 3. RIGHT JOIN
SELECT
    students.student_id,
    students.student_name,
    departments.department_name
FROM students
RIGHT JOIN departments
    ON students.department_id = departments.department_id;

-- 4. FULL OUTER JOIN
SELECT
    students.student_id,
    students.student_name,
    departments.department_name
FROM students
FULL OUTER JOIN departments
    ON students.department_id = departments.department_id;

-- Add a department without students
INSERT INTO departments
VALUES (5, 'Data Science');

GO

SELECT
    students.student_id,
    students.student_name,
    departments.department_name
FROM students
FULL OUTER JOIN departments
    ON students.department_id = departments.department_id;

-- 5. Find departments without students
SELECT
    departments.department_id,
    departments.department_name
FROM departments
LEFT JOIN students
    ON departments.department_id = students.department_id
WHERE students.student_id IS NULL;