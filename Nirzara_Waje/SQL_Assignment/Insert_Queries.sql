use Streamline_Internship;

#insert 10 stuudents
insert into Students (student_id, student_name, email, city, age, joining_date) values
(1,'Aarav Sharma', 'aarav@gmail.com', 'Pune', 21, '2026-01-10'),
(2, 'Sneha Patil', 'sneha@gmail.com', 'Nashik', 22, '2026-01-12'),
(3, 'Rahul More', 'rahul@gmail.com', 'Mumbai', 20, '2026-01-15'),
(4, 'Priya Joshi', 'priya@gmail.com', 'Nashik', 23, '2026-01-18'),
(5, 'Sakshi Desai', 'sakshi@gmail.com', 'Pune', 21, '2026-01-20'),
(6, 'Rohan Kulkarni', 'rohan@gmail.com', 'Ratnagiri', 24, '2026-01-22'),
(7, 'Ananya Shah', 'ananya@gmail.com', 'Mumbai', 22, '2026-01-25'),
(8, 'Siddharth Patil', 'siddharth@gmail.com', 'Nashik', 25, '2026-01-28'),
(9, 'Neha Sawant', 'neha@gmail.com', 'Pune', 20, '2026-02-01'),
(10, 'Karan Mehta', 'karan@gmail.com', 'Ratnagiri', 23, '2026-02-05');

select * from Students;

#insert 5 courses
INSERT INTO Courses
(course_id, course_name, duration, fees)
VALUES
(1, 'Python', 3, 5000.00),
(2, 'Java', 4, 6000.00),
(3, 'Web Development', 3, 4500.00),
(4, 'Data Science', 6, 8000.00),
(5, 'SQL', 2, 3000.00);

select * from Courses;

#6. Insert at least 15 enrollment records.
insert into Enrollments (enrollment_id, student_id, course_id, payment_status, marks) values
(1, 1, 1, 'Paid', 85),
(2, 2, 2, 'Paid', 90),
(3, 3, 3, 'Pending', 75),
(4, 4, 1, 'Paid', 88),
(5, 5, 4, 'Pending', 92),
(6, 6, 5, 'Paid', 78),
(7, 7, 2, 'Paid', 82),
(8, 8, 3, 'Pending', 70),
(9, 9, 5, 'Paid', 95),
(10, 10, 4, 'Paid', 86),
(11, 1, 2, 'Paid', 89),
(12, 2, 5, 'Pending', 76),
(13, 3, 1, 'Paid', 80),
(14, 5, 3, 'Paid', 91),
(15, 7, 4, 'Pending', 84);

select * from Enrollments;