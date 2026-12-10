USE Streamline_Internship;

-- Task 4:Insert at least 10 students
INSERT INTO Students (student_id, student_name, email, city, age, joining_date) VALUES
(1,  'Sahil Mate', 'matesahil@gmail.com', 'Chiplun', 22, '2026-01-01'),
(2,  'Prasad Dalvi', 'prasaddalvi@zoho.com', 'Khed',   21, '2026-01-05'),
(3,  'Priya Desai', 'priyad@yahoo.com', 'Nashik', 22, '2026-01-20'),
(4,  'Rohan Kapase', 'rohank@yahoo.com', 'Kolhapur', 24, '2026-01-23'),
(5,  'Vinit Shinde', 'vinitshinde@gmail.com', 'Kolhapur', 22, '2026-02-03'),
(6,  'Swaraj Kadam', 'swarajk@outlook.com', 'Mumbai', 21, '2026-02-08'),
(7,  'Tanzila Chaugole', 'tanzilac@outlook.com', 'Thane', 21, '2026-02-08'),
(8,  'Aditya Pujari', 'adityap@gmail.com', 'Pune', 22, '2026-03-01'),
(9,  'Samarth Shinde', 'samarthshinde@gmail.com', 'Nashik', 20, '2026-03-13'),
(10, 'Krishnakumar Gupta', 'krishnakumar@yahoo.com', 'Roha', 23, '2026-03-14'),
(11, 'Athrava Ghosalkar', 'athravag@gmail.com', 'Thane',  23, '2026-03-22'),
(12, 'Sagar Shah', 'sagars@gmail.com', 'Chiplun', 26, '2026-03-27');

-- Task 5: Insert at least 5 courses
INSERT INTO Courses (course_id, course_name, duration, fees) VALUES
(101, 'Cloud Computing', 3, 15000.00),
(102, 'SQL & Databases', 2, 10000.00),
(103, 'Web Development', 4, 20000.00),
(104, 'Data Science', 6, 35000.00),
(105, 'Java Programming', 3, 18000.00),
(106, 'Python Programming', 4, 28000.00);

-- Task 6: Insert at least 15 enrollment records
INSERT INTO Enrollments (enrollment_id, student_id, course_id, payment_status, marks) VALUES
(1001, 1,  101, 'Paid',    88),
(1002, 1,  102, 'Paid',    92),
(1003, 2,  101, 'Paid',    76),
(1004, 2,  104, 'Pending', 84),
(1005, 3,  102, 'Paid',    79),
(1006, 3,  103, 'Pending', 81),
(1007, 4,  103, 'Paid',    90),
(1008, 4,  105, 'Paid',    73),
(1009, 5,  101, 'Pending', 95),
(1010, 6,  104, 'Paid',    68),
(1011, 7,  102, 'Paid',    85),
(1012, 8,  105, 'Pending', 77),
(1013, 8,  101, 'Paid',    82),
(1014, 9,  103, 'Paid',    91),
(1015, 10, 104, 'Pending', 64);

-- Verify inserted row counts
SELECT 'Students'    AS Table_Name, COUNT(*) AS Row_Count FROM Students
UNION ALL
SELECT 'Courses'     AS Table_Name, COUNT(*) AS Row_Count FROM Courses
UNION ALL
SELECT 'Enrollments' AS Table_Name, COUNT(*) AS Row_Count FROM Enrollments;
