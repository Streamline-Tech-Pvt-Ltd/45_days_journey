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