-- Insert at least 10 students.
INSERT INTO Student VALUES
(1, 'Rahul Patil', 'rahul@gmail.com', 'Pune', 21, '2026-01-10'),
(2, 'Priya Sharma', 'priya@gmail.com', 'Mumbai', 22, '2026-01-12'),
(3, 'Amit Joshi', 'amit@gmail.com', 'Nashik', 20, '2026-01-15'),
(4, 'Sneha Kulkarni', 'sneha@gmail.com', 'Dhule', 21, '2026-01-18'),
(5, 'Rohit More', 'rohit@gmail.com', 'Pune', 23, '2026-01-20'),
(6, 'Neha Patil', 'neha@gmail.com', 'Kolhapur', 20, '2026-01-22'),
(7, 'Akash Shah', 'akash@gmail.com', 'Mumbai', 22, '2026-01-25'),
(8, 'Pooja Deshmukh', 'pooja@gmail.com', 'Nashik', 21, '2026-01-28'),
(9, 'Karan Jadhav', 'karan@gmail.com', 'Dhule', 24, '2026-02-01'),
(10, 'Snehal Pawar', 'snehal@gmail.com', 'Pune', 22, '2026-02-05');


-- Insert at least 5 courses.
INSERT INTO Course VALUES
(101, 'Python Programming', 60, 5000.00),
(102, 'Data Analytics', 90, 8000.00),
(103, 'Web Development', 120, 10000.00),
(104, 'Machine Learning', 90, 12000.00),
(105, 'SQL Database', 45, 4000.00);

-- Insert at least 15 enrollments.
INSERT INTO Enrollment VALUES
(1001, 1, 101, 'Paid', 85),
(1002, 2, 102, 'Paid', 90),
(1003, 3, 103, 'Pending', 78),
(1004, 4, 104, 'Paid', 88),
(1005, 5, 105, 'Paid', 92),
(1006, 6, 101, 'Pending', 75),
(1007, 7, 102, 'Paid', 89),
(1008, 8, 103, 'Paid', 82),
(1009, 9, 104, 'Pending', 70),
(1010, 10, 105, 'Paid', 95),
(1011, 1, 102, 'Paid', 87),
(1012, 2, 103, 'Pending', 80),
(1013, 3, 104, 'Paid', 91),
(1014, 5, 101, 'Paid', 84),
(1015, 7, 105, 'Pending', 76);

-- display all the students.
SELECT * FROM Student;

-- display only student names and city
SELECT Student_name, City FROM Student;

-- find students whose age is greater than 21.
SELECT * FROM Student WHERE Age > 21;

-- display students from nashik
SELECT * FROM Student WHERE City = 'Nashik';
