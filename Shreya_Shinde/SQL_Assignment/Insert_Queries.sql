-- 4. Insert at least 10 students.
INSERT INTO Students (student_id, student_name, email, city, age, Joining_date) VALUES
(1, 'Rahul', 'rahul@email.com', 'Mumbai', 20, '2023-01-15'),
(2, 'Priya', 'priya@email.com', 'Delhi', 22, '2023-01-16'),
(3, 'Amit', 'amit@email.com', 'Pune', 21, '2023-01-17'),
(4, 'Neha', 'neha@email.com', 'Chennai', 23, '2023-01-18'),
(5, 'Ravi', 'ravi@email.com', 'Hyderabad', 20, '2023-01-19'),
(6, 'Pooja', 'pooja@email.com', 'Bengaluru', 22, '2023-01-20'),
(7, 'Kiran', 'kiran@email.com', 'Kolkata', 21, '2023-01-21'),
(8, 'Anita', 'anita@email.com', 'Jaipur', 23, '2023-01-22'),
(9, 'Vijay', 'vijay@email.com', 'Nagpur', 20, '2023-01-23'),
(10, 'Sita', 'sita@email.com', 'Indore', 22, '2023-01-24');

INSERT INTO Students (student_id, student_name, email, city, age, Joining_date) VALUES
(11, 'Om', 'om@email.com', 'Nashik', 21, '2023-01-25'),
(12, 'Riya', 'riya@email.com', 'Nashik', 20, '2023-01-26'),
(13, 'Akash', 'akash@email.com', 'Nashik', 22, '2023-01-27');

-- 5. Insert at least 5 courses.
INSERT INTO Courses VALUES
(1, 'Python Programming', 30, 15000.00),
(2, 'Data Science', 45, 25000.00),
(3, 'Web Development', 60, 20000.00),
(4, 'Machine Learning', 50, 30000.00),
(5, 'Database Management', 40, 18000.00);

-- 6. Insert at least 15 enrollments.
INSERT INTO Enrollments VALUES
(1, 1, 101, 'Paid', 85),
(2, 2, 102, 'Pending', 78),
(3, 3, 103, 'Paid', 92),
(4, 4, 101, 'Paid', 67),
(5, 5, 102, 'Pending', 88),
(6, 6, 103, 'Paid', 75),
(7, 7, 101, 'Paid', 81),
(8, 8, 102, 'Pending', 70),
(9, 9, 103, 'Paid', 95),
(10, 10, 101, 'Paid', 89),
(11, 1, 102, 'Pending', 76),
(12, 2, 103, 'Paid', 84),
(13, 3, 101, 'Paid', 91),
(14, 4, 102, 'Pending', 73),
(15, 5, 103, 'Paid', 87);

-- 7. Display all student records.
SELECT * FROM Students;

-- 8. Display only student names and cities.
SELECT student_name, city FROM Students;

-- 9. Find students whose age is greater than 21.
SELECT * FROM Students where age > 21;

-- 10. Display students from Nashik.
SELECT * FROM Students where city = 'Nashik';
