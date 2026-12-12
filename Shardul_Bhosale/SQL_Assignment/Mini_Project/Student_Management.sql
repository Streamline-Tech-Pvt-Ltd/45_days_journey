CREATE DATABASE IF NOT EXISTS Student_Course_Management;

USE Student_Course_Management;


-- 1. Create Students Table

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50),
    age INT,
    joining_date DATE
);


-- 2. Create Courses Table

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    duration INT,
    fees DECIMAL(10,2)
);


-- 3. Create Enrollments Table

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    payment_status VARCHAR(20),
    marks INT,

    FOREIGN KEY (student_id)
    REFERENCES Students(student_id),

    FOREIGN KEY (course_id)
    REFERENCES Courses(course_id)
);

show tables;

INSERT INTO Students
(student_id, student_name, email, city, age, joining_date)
VALUES
(1, 'Aarav Sharma', 'aarav@gmail.com', 'Mumbai', 21, '2026-01-10'),
(2, 'Sneha Patil', 'sneha@gmail.com', 'Pune', 22, '2026-01-12'),
(3, 'Rahul Deshmukh', 'rahul@gmail.com', 'Nashik', 23, '2026-01-15'),
(4, 'Priya Kulkarni', 'priya@gmail.com', 'Pune', 20, '2026-01-18'),
(5, 'Amit Joshi', 'amit@gmail.com', 'Mumbai', 22, '2026-01-20'),
(6, 'Pooja Shinde', 'pooja@gmail.com', 'Nashik', 21, '2026-01-22'),
(7, 'Rohan Mehta', 'rohan@gmail.com', 'Thane', 24, '2026-01-25'),
(8, 'Ayesha Shaikh', 'ayesha@gmail.com', 'Pune', 23, '2026-01-27'),
(9, 'Karan Shah', 'karan@gmail.com', 'Mumbai', 22, '2026-02-01'),
(10, 'Neha Pawar', 'neha@gmail.com', 'Nashik', 20, '2026-02-03'),
(11, 'Sahil More', 'sahil@gmail.com', 'Pune', 21, '2026-02-05'),
(12, 'Isha Gupta', 'isha@gmail.com', 'Mumbai', 22, '2026-02-08'),
(13, 'Om Jadhav', 'om@gmail.com', 'Nashik', 23, '2026-02-10'),
(14, 'Ananya Rao', 'ananya@gmail.com', 'Thane', 21, '2026-02-12'),
(15, 'Vikram Singh', 'vikram@gmail.com', 'Pune', 24, '2026-02-15'),
(16, 'Kavya Nair', 'kavya@gmail.com', 'Mumbai', 20, '2026-02-18'),
(17, 'Aditya Patil', 'aditya@gmail.com', 'Nashik', 22, '2026-02-20'),
(18, 'Meera Joshi', 'meera@gmail.com', 'Pune', 23, '2026-02-22'),
(19, 'Arjun More', 'arjun@gmail.com', 'Thane', 21, '2026-02-25'),
(20, 'Sana Khan', 'sana@gmail.com', 'Mumbai', 22, '2026-02-28');

INSERT INTO Courses
(course_id, course_name, duration, fees)
VALUES
(1, 'Python Programming', 3, 8000),
(2, 'Data Science', 6, 15000),
(3, 'Machine Learning', 4, 12000),
(4, 'Web Development', 3, 10000),
(5, 'SQL Database', 2, 5000);

SELECT * FROM Students;
SELECT * FROM Courses;

INSERT INTO Enrollments
(enrollment_id, student_id, course_id, payment_status, marks)
VALUES
(1, 1, 1, 'Paid', 85),
(2, 1, 2, 'Paid', 90),
(3, 2, 1, 'Pending', 76),
(4, 2, 3, 'Paid', 88),
(5, 3, 2, 'Pending', 72),
(6, 3, 4, 'Paid', 81),
(7, 4, 1, 'Paid', 92),
(8, 4, 5, 'Pending', 78),
(9, 5, 2, 'Paid', 87),
(10, 5, 3, 'Paid', 91),
(11, 6, 4, 'Pending', 69),
(12, 6, 5, 'Paid', 84),
(13, 7, 1, 'Paid', 73),
(14, 7, 2, 'Pending', 80),
(15, 8, 3, 'Paid', 89),
(16, 8, 4, 'Paid', 94),
(17, 9, 2, 'Pending', 75),
(18, 9, 5, 'Paid', 82),
(19, 10, 1, 'Paid', 86),
(20, 10, 3, 'Pending', 71),
(21, 11, 4, 'Paid', 88),
(22, 11, 5, 'Pending', 77),
(23, 12, 2, 'Paid', 93),
(24, 12, 3, 'Paid', 85),
(25, 13, 1, 'Pending', 68),
(26, 13, 4, 'Paid', 90),
(27, 14, 2, 'Paid', 79),
(28, 15, 3, 'Pending', 74),
(29, 16, 5, 'Paid', 91),
(30, 17, 1, 'Paid', 83);

SELECT * FROM Enrollments;

SELECT COUNT(*) AS total_enrollments
FROM Enrollments;

--CRUD Operations
--CREATE
insert into students
(student_id, student_name, email, city, age, joining_date)
values
(21,'Test Student','teststudents@gmail.com','Pune',21,'2026-03-01');

--READ
SELECT * FROM Students;

--UPDATE
UPDATE Students
SET city = 'Mumbai'
WHERE student_id = 21;

SELECT * FROM Students
WHERE student_id = 21;

--DELETE
DELETE FROM Students
WHERE student_id = 21;

SELECT * FROM Students
WHERE student_id = 21;

--JOINS Operations
--INNER JOIN
SELECT
    s.student_id,
    s.student_name,
    c.course_name,
    e.marks,
    e.payment_status
FROM Students s
INNER JOIN Enrollments e
    ON s.student_id = e.student_id
INNER JOIN Courses c
    ON e.course_id = c.course_id;

--LEFT JOIN
SELECT
    s.student_id,
    s.student_name,
    c.course_name
FROM Students s
LEFT JOIN Enrollments e
    ON s.student_id = e.student_id
LEFT JOIN Courses c
    ON e.course_id = c.course_id;

--RIGHT JOIN
SELECT
    c.course_id,
    c.course_name,
    s.student_name
FROM Students s
RIGHT JOIN Enrollments e
    ON s.student_id = e.student_id
RIGHT JOIN Courses c
    ON e.course_id = c.course_id;

--CROSS JOIN
SELECT
    s.student_name,
    c.course_name
FROM Students s
CROSS JOIN Courses c;

--Project Reports
--Course_wise enrollment report
SELECT
    c.course_id,
    c.course_name,
    COUNT(e.enrollment_id) AS total_students
FROM Courses c
LEFT JOIN Enrollments e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_students DESC;

--Students_wise marks report
SELECT
    s.student_id,
    s.student_name,
    c.course_name,
    e.marks
FROM Students s
INNER JOIN Enrollments e
    ON s.student_id = e.student_id
INNER JOIN Courses c
    ON e.course_id = c.course_id
ORDER BY s.student_id;

--Pending Payment report
SELECT
    s.student_id,
    s.student_name,
    c.course_name,
    c.fees,
    e.payment_status
FROM Students s
INNER JOIN Enrollments e
    ON s.student_id = e.student_id
INNER JOIN Courses c
    ON e.course_id = c.course_id
WHERE e.payment_status = 'Pending'
ORDER BY s.student_name;

--Summary
SELECT
    (SELECT COUNT(*) FROM Students) AS total_students,
    (SELECT COUNT(*) FROM Courses) AS total_courses,
    (SELECT COUNT(*) FROM Enrollments) AS total_enrollments;

--SQL Views
-- View – Student Course Details
CREATE OR REPLACE VIEW Student_Course_Details AS
SELECT
    s.student_id,
    s.student_name,
    s.email,
    c.course_name,
    c.fees,
    e.marks,
    e.payment_status
FROM Students s
INNER JOIN Enrollments e
    ON s.student_id = e.student_id
INNER JOIN Courses c
    ON e.course_id = c.course_id;

SELECT * FROM Student_Course_Details;

-- View – Pending Payment Details
CREATE OR REPLACE VIEW Pending_Payments AS
SELECT
    s.student_id,
    s.student_name,
    s.email,
    c.course_name,
    c.fees,
    e.payment_status
FROM Students s
INNER JOIN Enrollments e
    ON s.student_id = e.student_id
INNER JOIN Courses c
    ON e.course_id = c.course_id
WHERE e.payment_status = 'Pending';

SELECT * FROM Pending_Payments;

--Verify both views
SHOW FULL TABLES
WHERE Table_type = 'VIEW';