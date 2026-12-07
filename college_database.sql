CREATE TABLE IF NOT EXISTS departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS students_norm (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(100),
    age INT,
    department_id INT REFERENCES departments(department_id)
);

CREATE TABLE IF NOT EXISTS courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students_norm(student_id),
    course_id INT REFERENCES courses(course_id)
);

INSERT INTO departments (department_name)
SELECT v.name
FROM (VALUES ('CSE'), ('ECE'), ('IT')) AS v(name)
WHERE NOT EXISTS (
    SELECT 1 FROM departments d
    WHERE d.department_name = v.name
);

INSERT INTO students_norm (student_name, age, department_id)
SELECT v.name, v.age, d.department_id
FROM (VALUES
    ('Arun', 19, 'CSE'),
    ('Kumar', 18, 'ECE'),
    ('Ravi', 19, 'IT')
) AS v(name, age, dept)
JOIN departments d ON d.department_name = v.dept
WHERE NOT EXISTS (
    SELECT 1 FROM students_norm s
    WHERE s.student_name = v.name
);

INSERT INTO courses (course_name)
SELECT v.name
FROM (VALUES ('Java'), ('Python'), ('DBMS')) AS v(name)
WHERE NOT EXISTS (
    SELECT 1 FROM courses c
    WHERE c.course_name = v.name
);

INSERT INTO enrollments (student_id, course_id)
SELECT s.student_id, c.course_id
FROM students_norm s
CROSS JOIN courses c
WHERE (
    (s.student_name = 'Arun' AND c.course_name IN ('Java', 'DBMS'))
    OR (s.student_name = 'Kumar' AND c.course_name = 'Python')
    OR (s.student_name = 'Ravi' AND c.course_name = 'DBMS')
)
AND NOT EXISTS (
    SELECT 1 FROM enrollments e
    WHERE e.student_id = s.student_id
    AND e.course_id = c.course_id
);

SELECT * FROM departments;
SELECT * FROM students_norm;
SELECT * FROM courses;
SELECT * FROM enrollments;
