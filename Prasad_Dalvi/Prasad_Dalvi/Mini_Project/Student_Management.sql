
CREATE DATABASE Student_Course_DB;
USE Student_Course_DB;

CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    fees DECIMAL(10,2) NOT NULL
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    payment_status VARCHAR(20) DEFAULT 'Pending',
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);


INSERT INTO Students (full_name, email, phone, city) VALUES
('Aarav Sharma', 'aarav@gmail.com', '9876543210', 'Pune'),
('Diya Patil', 'diya@gmail.com', '9876543211', 'Mumbai'),
('Kabir Verma', 'kabir@gmail.com', '9876543212', 'Nashik'),
('Ananya Sondkar', 'ananya@gmail.com', '9876543213', 'Pune'),
('Rohan Joshi', 'rohan@gmail.com', '9876543214', 'Nagpur'),
('Meera Nair', 'meera@gmail.com', '9876543215', 'Mumbai'),
('Vikram Desai', 'vikram@gmail.com', '9876543216', 'Pune'),
('Sanya Mhapuskar', 'sanya@gmail.com', '9876543217', 'Delhi'),
('Arjun Rao', 'arjun@gmail.com', '9876543218', 'Hyderabad'),
('Pooja Kulkarni', 'pooja@gmail.com', '9876543219', 'Nashik'),
('Karan Mehta', 'karan@gmail.com', '9876543220', 'Mumbai'),
('Neha Ghumaste', 'neha@gmail.com', '9876543221', 'Pune'),
('Rahul Bhosale', 'rahul@gmail.com', '9876543222', 'Kolkata'),
('Sneha Rao', 'sneha@gmail.com', '9876543223', 'Bangalore'),
('Aditya Dandekar', 'aditya@gmail.com', '9876543224', 'Pune'),
('Riya Shinde', 'riya@gmail.com', '9876543225', 'Mumbai'),
('Siddharth Jain', 'sid@gmail.com', '9876543226', 'Nashik'),
('Tanvi Shinde', 'tanvi@gmail.com', '9876543227', 'Ahmedabad'),
('Nikhil Rao', 'nikhil@gmail.com', '9876543228', 'Pune'),
('Isha Kanse', 'isha@gmail.com', '9876543229', 'Delhi');

-- 3. Insert 5 Courses
INSERT INTO Courses (course_name, fees) VALUES
('Python Programming', 12000.00),
('Data Analytics', 20000.00),
('Full Stack Web Dev', 25000.00),
('Java Backend', 18000.00),
('MySQL Mastery', 8000.00);


INSERT INTO Enrollments (student_id, course_id, enrollment_date, payment_status, marks) VALUES
(1, 1, '2026-02-01', 'Paid', 88),
(2, 2, '2026-02-02', 'Pending', 76),
(3, 3, '2026-02-03', 'Paid', 92),
(4, 1, '2026-02-04', 'Paid', 81),
(5, 4, '2026-02-05', 'Pending', 69),
(6, 2, '2026-02-06', 'Paid', 95),
(7, 5, '2026-02-07', 'Paid', 84),
(8, 3, '2026-02-08', 'Pending', 72),
(9, 1, '2026-02-09', 'Paid', 90),
(10, 4, '2026-02-10', 'Paid', 78);


INSERT INTO Courses (course_name, fees) VALUES ('UI/UX Design', 15000.00);
SELECT * FROM Courses;
UPDATE Enrollments SET payment_status = 'Paid' WHERE enrollment_id = 2;
DELETE FROM Courses WHERE course_name = 'UI/UX Design';


SELECT s.full_name, c.course_name FROM Enrollments e
INNER JOIN Students s ON e.student_id = s.student_id
INNER JOIN Courses c ON e.course_id = c.course_id;


SELECT s.full_name, e.course_id FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id;


SELECT s.full_name, c.course_name FROM Enrollments e
RIGHT JOIN Courses c ON e.course_id = c.course_id
LEFT JOIN Students s ON e.student_id = s.student_id;

SELECT c.course_name, COUNT(e.enrollment_id) AS total_students
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

SELECT s.full_name, c.course_name, e.marks
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id
ORDER BY e.marks DESC;

SELECT s.full_name, s.phone, c.course_name, c.fees
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE e.payment_status = 'Pending';


CREATE VIEW Pending_Payments_View AS
SELECT s.full_name, s.email, c.course_name, c.fees
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE e.payment_status = 'Pending';

CREATE VIEW Top_Scorers_View AS
SELECT s.full_name, c.course_name, e.marks
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE e.marks >= 85;