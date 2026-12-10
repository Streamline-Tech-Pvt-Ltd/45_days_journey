USE Streamline_Internship;

--Task 4
INSERT INTO Students
(student_id, student_name, email, city, age, joining_date)
VALUES
(1, 'Shardul Bhosale', 'shardul@gmail.com', 'Nashik', 21, '2026-01-10'),
(2, 'Sneha Patil', 'sneha@gmail.com', 'Pune', 22, '2026-01-12'),
(3, 'Rahul Sharma', 'rahul@gmail.com', 'Mumbai', 23, '2026-01-15'),
(4, 'Priya Deshmukh', 'priya@gmail.com', 'Nashik', 20, '2026-01-18'),
(5, 'Sakshi Kulkarni', 'sakshi@gmail.com', 'Pune', 24, '2026-01-20'),
(6, 'Amit Joshi', 'amit@yahoo.com', 'Nashik', 22, '2026-01-22'),
(7, 'Pooja Patil', 'pooja@gmail.com', 'Mumbai', 25, '2026-01-25'),
(8, 'Sameer Khan', 'sameer@gmail.com', 'Pune', 21, '2026-01-28'),
(9, 'Ayesha Shaikh', 'ayesha@gmail.com', 'Nashik', 23, '2026-02-01'),
(10, 'Rohan Mehta', 'rohan@yahoo.com', 'Thane', 19, '2026-02-05');

--Task 7
SELECT * FROM Students;

--Task 5
INSERT INTO Courses
(course_id, course_name, duration, fees)
VALUES
(1, 'Python', 3, 8000.00),
(2, 'Data Science', 6, 15000.00),
(3, 'Machine Learning', 4, 12000.00),
(4, 'Web Development', 5, 10000.00),
(5, 'SQL Database', 2, 5000.00);
SELECT * FROM Courses;

--Task 6
INSERT INTO Enrollments
(enrollment_id, student_id, course_id, payment_status, marks)
VALUES
(1, 1, 1, 'Paid', 85),
(2, 2, 2, 'Pending', 78),
(3, 3, 3, 'Paid', 90),
(4, 4, 1, 'Paid', 88),
(5, 5, 4, 'Pending', 72),
(6, 6, 2, 'Paid', 81),
(7, 7, 3, 'Paid', 95),
(8, 8, 1, 'Pending', 69),
(9, 9, 4, 'Paid', 87),
(10, 1, 2, 'Paid', 92),
(11, 2, 3, 'Paid', 76),
(12, 3, 1, 'Pending', 83),
(13, 4, 2, 'Paid', 89),
(14, 5, 3, 'Paid', 91),
(15, 6, 4, 'Pending', 74);
SELECT * FROM Enrollments;

--Task 8
select student_name, city from students;