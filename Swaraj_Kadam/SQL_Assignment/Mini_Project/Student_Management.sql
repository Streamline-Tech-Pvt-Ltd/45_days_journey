-- 4 related tables.
CREATE DATABASE IF NOT EXISTS Student_Course_Management;
USE Student_Course_Management;

DROP VIEW IF EXISTS vw_student_performance;
DROP VIEW IF EXISTS vw_pending_payments;
DROP VIEW IF EXISTS vw_course_summary;

DROP TABLE IF EXISTS Payments;
DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Students;

-- Table 1: Students
CREATE TABLE Students (
    student_id   INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    email        VARCHAR(100) NOT NULL UNIQUE,
    phone        VARCHAR(15),
    city         VARCHAR(50) NOT NULL,
    age          INT CHECK (age >= 16 AND age <= 60),
    joining_date DATE NOT NULL
);

-- Table 2: Courses
CREATE TABLE Courses (
    course_id       INT PRIMARY KEY AUTO_INCREMENT,
    course_name     VARCHAR(100) NOT NULL UNIQUE,
    instructor_name VARCHAR(100) NOT NULL,
    duration_months INT NOT NULL CHECK (duration_months > 0),
    fees            DECIMAL(10, 2) NOT NULL CHECK (fees >= 0)
);

-- Table 3: Enrollments
CREATE TABLE Enrollments (
    enrollment_id   INT PRIMARY KEY AUTO_INCREMENT,
    student_id      INT NOT NULL,
    course_id       INT NOT NULL,
    enrollment_date DATE NOT NULL,
    marks           INT CHECK (marks BETWEEN 0 AND 100),
    status          VARCHAR(20) DEFAULT 'Active',
    CONSTRAINT fk_scms_student FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE,
    CONSTRAINT fk_scms_course  FOREIGN KEY (course_id)  REFERENCES Courses(course_id)  ON DELETE RESTRICT,
    CONSTRAINT uq_student_course UNIQUE (student_id, course_id)
);

-- Table 4: Payments
CREATE TABLE Payments (
    payment_id     INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id  INT NOT NULL,
    amount_paid    DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    payment_date   DATE,
    payment_mode   VARCHAR(30),
    payment_status VARCHAR(20) NOT NULL CHECK (payment_status IN ('Paid', 'Pending', 'Partial')),
    CONSTRAINT fk_scms_enrollment FOREIGN KEY (enrollment_id) REFERENCES Enrollments(enrollment_id) ON DELETE CASCADE
);

-- Insert 20 Student Records
INSERT INTO Students (student_name, email, phone, city, age, joining_date) VALUES
('Aau Khedeker', 'anuk@gmail.com', '9820106780', 'Kalyan', 20, '2026-01-01'),
('Swara Patil', 'swarapatil@outlook.com', '9460108902', 'Nagpur', 22, '2026-01-03'),
('Siddharth Kadam', 'siddharthkadam@gmail.com', '9920115963', 'Pune', 21, '2026-01-05'),
('Priya Desai', 'priyad@yahoo.com', '9880135975', 'Pune', 21, '2026-01-09'),
('Rohan Kapase', 'rohankapase@yahoo.com', '9620156855', 'Mumbai', 26, '2026-01-11'),
('Nehal Shah', 'nehalshah@gmail.com', '9963138792', 'Pune', 27, '2026-01-20'),
('Sanjay Patil', 'sanketp@outlook.com', '9552879617', 'Nashik', 22, '2026-01-25'),
('Anuja Shinde', 'anujas@yahoo.com', '9825874136', 'Thane', 19, '2026-01-29'),
('Aditya Pujari', 'adityapujari@outlook.com', '9820145639', 'Khed', 23, '2026-01-30'),
('Piyush Shinde', 'piyushshinde@gmail.com', '9200145310', 'Nashik', 23, '2026-02-02'),
('Vikram Kadam', 'vikramk@yahoo.com', '9561503351', 'Chiplun', 21, '2026-02-06'),
('Swaraj Kadam', 'swarajk@yahoo.com', '9970105537', 'Thane', 21, '2026-02-11'),
('Omkar Mohite', 'omkarm@outlook.com', '9960103345', 'Nagpur', 26, '2026-02-16'),
('Sahil Mate', 'sahilm@gmail.com', '9561237562', 'Chiplun', 19, '2026-02-19'),
('Prasad Dalvi', 'prasaddalvi@outlook.com', '9612571596', 'Mumbai', 25, '2026-02-20'),
('Mahir Desai', 'mahirdesai@gmail.com', '9813578955', 'Thane', 26, '2026-02-22'),
('Kunal Pandya', 'kunalp@yahoo.com', '9820100017', 'Kalyan', 21, '2026-02-25'),
('Hardik Pandya', 'hardikp@gmail.com', '9820100018', 'Thane', 23, '2026-02-26'),
('Yashraj Rai', 'yashraj@gmail.com', '9820100019', 'Kalyan', 24, '2026-02-27'),
('Samarth Karanjkar', 'samarthk@outlook.com', '9820100020', 'Nagpur', 20, '2026-02-28');

-- Insert 6 Courses 
INSERT INTO Courses (course_name, instructor_name, duration_months, fees) VALUES
('Python Programming', 'Prof. Aparna Murkar', 1, 9000.00),
('SQL & Database Mgmt', 'Prof. Sanket Jadhav', 2, 10000.00),
('Full Stack Java', 'Prof. Pratik Oak', 3, 15000.00),
('Cloud Computing', 'Dr. Sachin Latkar', 2, 12000.00),
('Web Development', 'Prof. Mayur Jadhav', 3, 16000.00),
('DevOps & Cloud', 'Prof. Sameer Tathare', 4, 20000.00);

-- Insert 24 Enrollments
INSERT INTO Enrollments (student_id, course_id, enrollment_date, marks, status) VALUES
(1,  1, '2026-01-06', 91, 'Completed'),
(1,  2, '2026-01-10', 88, 'Completed'),
(2,  1, '2026-01-09', 84, 'Completed'),
(2,  4, '2026-01-14', 79, 'Active'),
(3,  3, '2026-01-13', 92, 'Completed'),
(4,  2, '2026-01-16', 76, 'Completed'),
(5,  4, '2026-01-20', 85, 'Active'),
(5,  1, '2026-01-22', 90, 'Completed'),
(6,  1, '2026-01-24', 95, 'Completed'),
(7,  5, '2026-01-29', 68, 'Active'),
(8,  2, '2026-02-02', 87, 'Completed'),
(8,  3, '2026-02-05', 81, 'Active'),
(9,  5, '2026-02-06', 74, 'Active'),
(10, 3, '2026-02-10', 89, 'Completed'),
(11, 4, '2026-02-14', 63, 'Active'),
(12, 1, '2026-02-18', 93, 'Completed'),
(13, 2, '2026-02-22', 78, 'Completed'),
(14, 3, '2026-02-26', 86, 'Active'),
(15, 4, '2026-03-02', 90, 'Active'),
(15, 2, '2026-03-04', 82, 'Completed'),
(16, 1, '2026-03-06', 77, 'Active'),
(17, 5, '2026-03-11', 71, 'Active'),
(18, 3, '2026-03-15', 84, 'Active'),
(18, 1, '2026-03-17', 88, 'Completed');

-- Insert Payment Records
INSERT INTO Payments (enrollment_id, amount_paid, payment_date, payment_mode, payment_status) VALUES
(1, 9000.00, '2026-01-06', 'UPI', 'Paid'),
(2, 10000.00, '2026-01-10', 'UPI', 'Paid'),
(3, 9000.00, '2026-01-09', 'Card', 'Paid'),
(4, 6000.00, '2026-01-14', 'NetBanking', 'Partial'),
(5, 15000.00, '2026-01-13', 'UPI', 'Paid'),
(6, 10000.00, '2026-01-16', 'Cash', 'Paid'),
(7, 0.00, NULL, NULL, 'Pending'),
(8, 9000.00, '2026-01-22', 'UPI', 'Paid'),
(9, 9000.00, '2026-01-24', 'Card', 'Paid'),
(10, 8000.00, '2026-01-29', 'UPI', 'Partial'),
(11, 10000.00, '2026-02-02', 'UPI', 'Paid'),
(12, 0.00, NULL, NULL, 'Pending'),
(13, 16000.00, '2026-02-06', 'NetBanking', 'Paid'),
(14, 15000.00, '2026-02-10', 'Card', 'Paid'),
(15, 0.00, NULL, NULL, 'Pending'),
(16, 9000.00, '2026-02-18', 'UPI', 'Paid'),
(17, 10000.00, '2026-02-22', 'Cash', 'Paid'),
(18, 7500.00, '2026-02-26', 'UPI', 'Partial'),
(19, 12000.00, '2026-03-02', 'NetBanking', 'Paid'),
(20, 10000.00, '2026-03-04', 'UPI', 'Paid'),
(21, 0.00, NULL, NULL, 'Pending'),
(22, 16000.00, '2026-03-11', 'Card', 'Paid'),
(23, 15000.00, '2026-03-15', 'UPI', 'Paid'),
(24, 9000.00, '2026-03-17', 'UPI', 'Paid');


-- SQL VIEWS (At Least 2 Required; 3 Created)
-- View 1: Student Performance Summary View
CREATE OR REPLACE VIEW vw_student_performance AS
SELECT
    s.student_id,
    s.student_name,
    s.city,
    c.course_name,
    e.marks,
    CASE
        WHEN e.marks >= 90 THEN 'A+'
        WHEN e.marks >= 80 THEN 'A'
        WHEN e.marks >= 70 THEN 'B'
        WHEN e.marks >= 60 THEN 'C'
        ELSE 'Needs Improvement'
    END AS grade,
    e.status AS enrollment_status
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c     ON e.course_id  = c.course_id;

-- View 2: Pending & Partial Payments View
CREATE OR REPLACE VIEW vw_pending_payments AS
SELECT
    p.payment_id,
    s.student_name,
    s.email,
    s.phone,
    c.course_name,
    c.fees AS total_fees,
    p.amount_paid,
    (c.fees - p.amount_paid) AS balance_due,
    p.payment_status
FROM Payments p
INNER JOIN Enrollments e ON p.enrollment_id = e.enrollment_id
INNER JOIN Students s    ON e.student_id    = s.student_id
INNER JOIN Courses c     ON e.course_id     = c.course_id
WHERE p.payment_status IN ('Pending', 'Partial');

-- View 3: Course Enrollment & Revenue Summary View
CREATE OR REPLACE VIEW vw_course_summary AS
SELECT
    c.course_id,
    c.course_name,
    c.instructor_name,
    c.fees,
    COUNT(e.enrollment_id)            AS total_enrolled,
    COALESCE(ROUND(AVG(e.marks), 2), 0) AS avg_marks,
    COALESCE(SUM(p.amount_paid), 0.00)  AS revenue_collected
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id     = e.course_id
LEFT JOIN Payments p    ON e.enrollment_id = p.enrollment_id
GROUP BY c.course_id, c.course_name, c.instructor_name, c.fees;


-- 15 IMPORTANT SQL QUERIES (CRUD, JOINS, REPORTS & ANALYTICS)
-- Query 1 (CRUD - CREATE)
INSERT INTO Students (student_name, email, phone, city, age, joining_date)
VALUES ('Rahul Gupta', 'rahulgupta@gmail.com', '9456258791', 'Thane', 25, '2026-03-01');

-- Query 2 (CRUD - READ)
SELECT * FROM Students WHERE email = 'rahulgupta@gmail.com';

-- Query 3 (CRUD - UPDATE)
UPDATE Students
SET phone = '9820199999', city = 'Mumbai'
WHERE email = 'rahulgupta@gmail.com';

-- Query 4 (CRUD - DELETE)
DELETE FROM Students
WHERE email = 'rahulgupta@gmail.com';

-- Query 5 (INNER JOIN): List all enrolled students with course name, marks, and payment status
SELECT s.student_name, c.course_name, e.marks, p.payment_status
FROM Students s
INNER JOIN Enrollments e ON s.student_id    = e.student_id
INNER JOIN Courses c     ON e.course_id     = c.course_id
INNER JOIN Payments p    ON e.enrollment_id = p.enrollment_id
ORDER BY s.student_name;

-- Query 6 (LEFT JOIN): Display all students, including unenrolled students
SELECT s.student_id, s.student_name, s.city, COALESCE(c.course_name, 'Not Enrolled') AS course_name
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
LEFT JOIN Courses c     ON e.course_id  = c.course_id
ORDER BY s.student_id;

-- Query 7 (RIGHT JOIN): Display all courses, including courses with zero enrollments
SELECT c.course_id, c.course_name, s.student_name
FROM Enrollments e
INNER JOIN Students s ON e.student_id = s.student_id
RIGHT JOIN Courses c  ON e.course_id  = c.course_id
ORDER BY c.course_id;

-- Query 8: Course-wise Enrollment Report
SELECT * FROM vw_course_summary
ORDER BY total_enrolled DESC;

-- Query 9: Student-wise Marks Report
SELECT
    s.student_id,
    s.student_name,
    COUNT(e.enrollment_id) AS courses_taken,
    ROUND(AVG(e.marks), 2) AS average_marks,
    MAX(e.marks)           AS highest_marks,
    MIN(e.marks)           AS lowest_marks
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name
ORDER BY average_marks DESC;

-- Query 10 (REPORT 3 - Mandatory): Pending & Partial Payment Report
SELECT * FROM vw_pending_payments
ORDER BY balance_due DESC;

-- Query 11: Find students who have not enrolled in any course
SELECT s.student_id, s.student_name, s.email, s.city
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- Query 12: Find top 5 highest-scoring enrollments using the performance view
SELECT student_name, course_name, marks, grade
FROM vw_student_performance
ORDER BY marks DESC
LIMIT 5;

-- Query 13: Total revenue collected vs. total pending balance across the institute
SELECT
    SUM(c.fees)                    AS total_expected_fees,
    SUM(p.amount_paid)             AS total_collected,
    SUM(c.fees - p.amount_paid)    AS total_outstanding
FROM Payments p
INNER JOIN Enrollments e ON p.enrollment_id = e.enrollment_id
INNER JOIN Courses c     ON e.course_id     = c.course_id;

-- Query 14: City-wise student distribution and average marks
SELECT
    s.city,
    COUNT(DISTINCT s.student_id) AS total_students,
    ROUND(AVG(e.marks), 2)       AS city_avg_marks
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
GROUP BY s.city
ORDER BY total_students DESC;

-- Query 15: Find students enrolled in more than one course
SELECT s.student_id, s.student_name, COUNT(e.course_id) AS course_count
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name
HAVING COUNT(e.course_id) > 1
ORDER BY course_count DESC;