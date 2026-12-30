-- SQL Data Analysis
-- Lesson 01: SQL Basics

-- Create a sample table
CREATE TABLE students (
    student_id INT,
    student_name VARCHAR(100),
    major VARCHAR(100),
    age INT
);

-- Insert sample data
INSERT INTO students VALUES
(1, 'Logan', 'Computer Science', 20),
(2, 'Amir', 'Information Systems', 21),
(3, 'Azriel', 'Civil Engineering', 19),
(4, 'Piere', 'Law', 20);

-- Display all students
SELECT * FROM students;

-- Display students majoring in Computer Science
SELECT *
FROM students
WHERE major = 'Computer Science';

-- Sort students by age
SELECT *
FROM students
ORDER BY age ASC;
