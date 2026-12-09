-- LEVEL 1: BASIC QUERIES
-- Database: college_db
-- Table: students

-- Query 1: Display all students
SELECT * FROM students;

-- Query 2: Display student name and email
SELECT student_name, email
FROM students;

-- Query 3: WHERE condition
SELECT *
FROM students
WHERE age >= 18;

-- Query 4: BETWEEN condition
SELECT *
FROM students
WHERE age BETWEEN 18 AND 25;

-- Query 5: ORDER BY ascending
SELECT *
FROM students
ORDER BY student_name ASC;

-- Query 6: LIMIT
SELECT *
FROM students
LIMIT 5;

-- Query 7: LIKE operator
SELECT *
FROM students
WHERE student_name LIKE 'A%';

-- Query 8: COUNT function
SELECT COUNT(*) AS total_students
FROM students;

-- Query 9: AVG function
SELECT AVG(age) AS average_age
FROM students;

-- Query 10: MIN and MAX functions
SELECTss
MIN(age) AS minimum_age,
MAX(age) AS maximum_age
FROM students;
