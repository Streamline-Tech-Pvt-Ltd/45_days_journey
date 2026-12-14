CREATE DATABASE Streamline_Internship;

USE Streamline_Internship;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    age INT,
    joining_date DATE
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    duration INT,
    fees DECIMAL(10,2)
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    payment_status VARCHAR(20),
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Students VALUES
(1, 'Sagar Karande', 'sagar@gmail.com', 'Nashik', 22, '2026-01-10'),
(2, 'Sneha Shinde', 'sneha@yahoo.com', 'Pune', 21, '2026-01-12'),
(3, 'Rohan Kapase', 'rohan@gmail.com', 'Mumbai', 24, '2026-01-15'),
(4, 'Priya Joshi', 'priya@gmail.com', 'Nashik', 20, '2026-01-18'),
(5, 'Amit Jadhav', 'amit@outlook.com', 'Pune', 23, '2026-01-20'),
(6, 'Sonia Kulkarni', 'sonia@gmail.com', 'Nagpur', 25, '2026-01-22'),
(7, 'Vikram Rathod', 'vikram@gmail.com', 'Nashik', 26, '2026-01-25'),
(8, 'Ananya Nair', 'ananya@gmail.com', 'Mumbai', 19, '2026-02-01'),
(9, 'Karan Shinde', 'karan@yahoo.com', 'Pune', 22, '2026-02-05'),
(10, 'Pooja Shinde', 'pooja@gmail.com', 'Nashik', 21, '2026-02-10');


INSERT INTO Courses VALUES
(101, 'Python', 45, 5000.00),
(102, 'SQL & Database', 30, 3500.00),
(103, 'Web Development', 60, 8000.00),
(104, 'Data Science', 90, 12000.00),
(105, 'Java Programming', 45, 6000.00);

INSERT INTO Enrollments VALUES
(1, 1, 101, 'Paid', 85),
(2, 1, 102, 'Paid', 90),
(3, 2, 101, 'Paid', 78),
(4, 2, 103, 'Pending', 82),
(5, 3, 104, 'Paid', 92),
(6, 3, 102, 'Paid', 88),
(7, 4, 101, 'Pending', 74),
(8, 5, 103, 'Paid', 80),
(9, 5, 104, 'Pending', 76),
(10, 6, 101, 'Paid', 95),
(11, 6, 102, 'Paid', 89),
(12, 7, 103, 'Paid', 68),
(13, 8, 101, 'Pending', 84),
(14, 9, 102, 'Paid', 91),
(15, 9, 104, 'Paid', 87);

SELECT * FROM Students;

SELECT student_name, city FROM Students;

SELECT * FROM Students WHERE age > 21;

SELECT * FROM Students WHERE city = 'Nashik';
