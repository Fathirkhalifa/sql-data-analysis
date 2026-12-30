USE LoganSQL;
GO

-- Total students
SELECT COUNT(*) AS total_students
FROM students;

-- Average age
SELECT AVG(age) AS average_age
FROM students;

-- Youngest student
SELECT MIN(age) AS youngest_age
FROM students;

-- Oldest student
SELECT MAX(age) AS oldest_age
FROM students;

-- Total students by major
SELECT major, COUNT(*) AS total_students
FROM students
GROUP BY major;

-- Average age of Computer Science students
SELECT AVG(age) AS average_age
FROM students
WHERE major = 'Computer Science';
