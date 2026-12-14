-- STUDENT COURSE MANAGEMENT SYSTEM
-- Mini Project

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS Student_Course_Management;

USE Student_Course_Management;

-- 2. Create Students Table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    age INT
);

-- 3. Create Courses Table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    duration INT,
    fees DECIMAL(10, 2)
);

-- 4. Create Enrollments Table
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    payment_status VARCHAR(20),
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students (student_id),
    FOREIGN KEY (course_id) REFERENCES Courses (course_id)
);

-- 5. Insert 20 Students
INSERT INTO
    Students
VALUES (
        1,
        'Aarav Sharma',
        'aarav@gmail.com',
        'Pune',
        21
    ),
    (
        2,
        'Sneha Patil',
        'sneha@gmail.com',
        'Nashik',
        22
    ),
    (
        3,
        'Rahul More',
        'rahul@gmail.com',
        'Mumbai',
        20
    ),
    (
        4,
        'Priya Joshi',
        'priya@gmail.com',
        'Nashik',
        23
    ),
    (
        5,
        'Sakshi Desai',
        'sakshi@gmail.com',
        'Pune',
        21
    ),
    (
        6,
        'Rohan Kulkarni',
        'rohan@gmail.com',
        'Ratnagiri',
        24
    ),
    (
        7,
        'Ananya Shah',
        'ananya@gmail.com',
        'Mumbai',
        22
    ),
    (
        8,
        'Siddharth Patil',
        'siddharth@gmail.com',
        'Nashik',
        25
    ),
    (
        9,
        'Neha Sawant',
        'neha@gmail.com',
        'Pune',
        20
    ),
    (
        10,
        'Karan Mehta',
        'karan@gmail.com',
        'Ratnagiri',
        23
    ),
    (
        11,
        'Pooja More',
        'pooja@gmail.com',
        'Mumbai',
        21
    ),
    (
        12,
        'Aditya Pawar',
        'aditya@gmail.com',
        'Pune',
        22
    ),
    (
        13,
        'Isha Joshi',
        'isha@gmail.com',
        'Nashik',
        20
    ),
    (
        14,
        'Omkar Patil',
        'omkar@gmail.com',
        'Ratnagiri',
        24
    ),
    (
        15,
        'Riya Shah',
        'riya@gmail.com',
        'Mumbai',
        22
    ),
    (
        16,
        'Vedant Desai',
        'vedant@gmail.com',
        'Pune',
        23
    ),
    (
        17,
        'Aditi Kulkarni',
        'aditi@gmail.com',
        'Nashik',
        21
    ),
    (
        18,
        'Sahil More',
        'sahil@gmail.com',
        'Mumbai',
        25
    ),
    (
        19,
        'Tanvi Sawant',
        'tanvi@gmail.com',
        'Ratnagiri',
        20
    ),
    (
        20,
        'Yash Mehta',
        'yash@gmail.com',
        'Pune',
        22
    );

-- 6. Insert 5 Courses
INSERT INTO
    Courses
VALUES (1, 'Python', 3, 5000),
    (2, 'Java', 4, 6000),
    (3, 'Web Development', 3, 4500),
    (4, 'Data Science', 6, 8000),
    (5, 'SQL', 2, 3000);

-- 7. Insert Enrollment Records
INSERT INTO
    Enrollments
VALUES (
        1,
        1,
        1,
        '2026-01-10',
        'Paid',
        85
    ),
    (
        2,
        2,
        2,
        '2026-01-11',
        'Paid',
        90
    ),
    (
        3,
        3,
        3,
        '2026-01-12',
        'Pending',
        75
    ),
    (
        4,
        4,
        1,
        '2026-01-13',
        'Paid',
        88
    ),
    (
        5,
        5,
        4,
        '2026-01-14',
        'Pending',
        92
    ),
    (
        6,
        6,
        5,
        '2026-01-15',
        'Paid',
        78
    ),
    (
        7,
        7,
        2,
        '2026-01-16',
        'Paid',
        82
    ),
    (
        8,
        8,
        3,
        '2026-01-17',
        'Pending',
        70
    ),
    (
        9,
        9,
        5,
        '2026-01-18',
        'Paid',
        95
    ),
    (
        10,
        10,
        4,
        '2026-01-19',
        'Paid',
        86
    ),
    (
        11,
        11,
        1,
        '2026-01-20',
        'Paid',
        89
    ),
    (
        12,
        12,
        2,
        '2026-01-21',
        'Pending',
        76
    ),
    (
        13,
        13,
        3,
        '2026-01-22',
        'Paid',
        80
    ),
    (
        14,
        14,
        4,
        '2026-01-23',
        'Paid',
        91
    ),
    (
        15,
        15,
        5,
        '2026-01-24',
        'Pending',
        84
    ),
    (
        16,
        16,
        1,
        '2026-01-25',
        'Paid',
        87
    ),
    (
        17,
        17,
        2,
        '2026-01-26',
        'Paid',
        93
    ),
    (
        18,
        18,
        3,
        '2026-01-27',
        'Pending',
        79
    ),
    (
        19,
        19,
        4,
        '2026-01-28',
        'Paid',
        88
    ),
    (
        20,
        20,
        5,
        '2026-01-29',
        'Paid',
        90
    ),
    (
        21,
        1,
        2,
        '2026-02-01',
        'Paid',
        89
    ),
    (
        22,
        2,
        5,
        '2026-02-02',
        'Pending',
        76
    ),
    (
        23,
        3,
        1,
        '2026-02-03',
        'Paid',
        80
    ),
    (
        24,
        5,
        3,
        '2026-02-04',
        'Paid',
        91
    ),
    (
        25,
        7,
        4,
        '2026-02-05',
        'Pending',
        84
    );

-- 8. Display All Students
SELECT * FROM Students;

-- 9. Display All Courses
SELECT * FROM Courses;

-- 10. Display All Enrollments
SELECT * FROM Enrollments;

-- 11. Search Student by ID
SELECT * FROM Students WHERE student_id = 1;

-- 12. Display Students from Pune
SELECT * FROM Students WHERE city = 'Pune';

-- 13. Update Student City
UPDATE Students SET city = 'Mumbai' WHERE student_id = 1;

-- 14. Update Student Email
UPDATE Students
SET
    email = 'aarav.sharma@gmail.com'
WHERE
    student_id = 1;

-- 15. Display Student Names with Course Names
SELECT Students.student_name, Courses.course_name
FROM
    Students
    INNER JOIN Enrollments ON Students.student_id = Enrollments.student_id
    INNER JOIN Courses ON Enrollments.course_id = Courses.course_id;

-- 16. Count Students Enrolled in Each Course
SELECT Courses.course_name, COUNT(Enrollments.student_id) AS total_students
FROM Courses
    LEFT JOIN Enrollments ON Courses.course_id = Enrollments.course_id
GROUP BY
    Courses.course_id,
    Courses.course_name;

-- 17. Find Average Marks in Each Course
SELECT Courses.course_name, AVG(Enrollments.marks) AS average_marks
FROM Courses
    INNER JOIN Enrollments ON Courses.course_id = Enrollments.course_id
GROUP BY
    Courses.course_id,
    Courses.course_name;

-- 18. Display Students with Marks Above 80
SELECT Students.student_name, Enrollments.marks
FROM Students
    INNER JOIN Enrollments ON Students.student_id = Enrollments.student_id
WHERE
    Enrollments.marks > 80;

-- 19. Display Students with Pending Payments
SELECT Students.student_name, Courses.course_name, Enrollments.payment_status
FROM
    Students
    INNER JOIN Enrollments ON Students.student_id = Enrollments.student_id
    INNER JOIN Courses ON Enrollments.course_id = Courses.course_id
WHERE
    Enrollments.payment_status = 'Pending';

-- 20. Find the Highest Marks
SELECT MAX(marks) AS highest_marks FROM Enrollments;

-- 21. Display Course with Highest Fees
SELECT * FROM Courses WHERE fees = ( SELECT MAX(fees) FROM Courses );

-- 22. Display Total Number of Students
SELECT COUNT(*) AS total_students FROM Students;

-- 23. Display Total Course Fees
SELECT SUM(fees) AS total_course_fees FROM Courses;

-- 24. Create First View
CREATE VIEW Student_Course_View AS
SELECT Students.student_name, Courses.course_name, Enrollments.payment_status, Enrollments.marks
FROM
    Students
    INNER JOIN Enrollments ON Students.student_id = Enrollments.student_id
    INNER JOIN Courses ON Enrollments.course_id = Courses.course_id;

-- 25. Display First View
SELECT * FROM Student_Course_View;

-- 26. Create Second View
CREATE VIEW Course_Report_View AS
SELECT
    Courses.course_name,
    COUNT(Enrollments.enrollment_id) AS total_enrollments,
    AVG(Enrollments.marks) AS average_marks
FROM Courses
    LEFT JOIN Enrollments ON Courses.course_id = Enrollments.course_id
GROUP BY
    Courses.course_id,
    Courses.course_name;

-- 27. Display Second View
SELECT * FROM Course_Report_View;

-- 28. Create Index on Student Email
CREATE INDEX idx_email ON Students (email);

-- 29. Search Student Using Email
SELECT * FROM Students WHERE email = 'aarav.sharma@gmail.com';

-- 30. Delete an Enrollment Record (Safe Demonstration)
START TRANSACTION;

DELETE FROM Enrollments WHERE enrollment_id = 25;

ROLLBACK;

-- 31. Display Final Student-Course Report
SELECT Students.student_id, Students.student_name, Courses.course_name, Enrollments.marks, Enrollments.payment_status
FROM
    Students
    INNER JOIN Enrollments ON Students.student_id = Enrollments.student_id
    INNER JOIN Courses ON Enrollments.course_id = Courses.course_id;

--comment