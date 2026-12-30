USE LoganSQL;
GO

-- 1. Count students by major
SELECT
    major,
    COUNT(*) AS total_students
FROM students
GROUP BY major;

-- 2. Find majors with more than one student
SELECT
    major,
    COUNT(*) AS total_students
FROM students
GROUP BY major
HAVING COUNT(*) > 1;

-- 3. Group students by age
SELECT
    age,
    COUNT(*) AS total_students
FROM students
GROUP BY age
ORDER BY age ASC;

-- 4. Find majors with average age above 19
SELECT
    major,
    AVG(age) AS average_age
FROM students
GROUP BY major
HAVING AVG(age) > 19;