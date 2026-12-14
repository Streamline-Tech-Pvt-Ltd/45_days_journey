-- PART 6: PRACTICAL MINI PROJECT
-- MINI PROJECT: STUDENT COURSE MANAGEMENT SYSTEM
-- Objective: Design a relational database to manage students, courses, enrollments, and payments.
-- Project Requirements

-- 1. Create a minimum of 3 related tables.
-- 4. Use Primary Key and Foreign Key constraints.
create table Student (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    date_of_birth DATE
);

create table Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    course_description TEXT,
    credits INT
);

create table enrollment (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

create table Payment (
    payment_id INT PRIMARY KEY,
    student_id INT,
    amount DECIMAL(10, 2),
    payment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Student(student_id)
);

-- 2. Insert at least 20 student records.
INSERT INTO Student (student_id, first_name, last_name, email, date_of_birth)
VALUES
(1, 'Aarav', 'Sharma', 'aarav.sharma@gmail.com', '2003-01-15'),
(2, 'Priya', 'Patil', 'priya.patil@gmail.com', '2002-05-20'),
(3, 'Rahul', 'Deshmukh', 'rahul.deshmukh@gmail.com', '2003-08-12'),
(4, 'Sneha', 'Joshi', 'sneha.joshi@gmail.com', '2002-11-25'),
(5, 'Rohan', 'Kulkarni', 'rohan.kulkarni@gmail.com', '2003-03-10'),
(6, 'Ananya', 'Shinde', 'ananya.shinde@gmail.com', '2002-07-18'),
(7, 'Aditya', 'More', 'aditya.more@gmail.com', '2003-09-05'),
(8, 'Sakshi', 'Pawar', 'sakshi.pawar@gmail.com', '2002-02-14'),
(9, 'Karan', 'Jadhav', 'karan.jadhav@gmail.com', '2003-06-22'),
(10, 'Pooja', 'Kadam', 'pooja.kadam@gmail.com', '2002-12-08'),
(11, 'Om', 'Chavan', 'om.chavan@gmail.com', '2003-04-17'),
(12, 'Neha', 'Gupta', 'neha.gupta@gmail.com', '2002-10-30'),
(13, 'Akash', 'Mane', 'akash.mane@gmail.com', '2003-07-09'),
(14, 'Isha', 'Desai', 'isha.desai@gmail.com', '2002-03-21'),
(15, 'Siddharth', 'Naik', 'siddharth.naik@gmail.com', '2003-11-11'),
(16, 'Kavya', 'Mehta', 'kavya.mehta@gmail.com', '2002-06-16'),
(17, 'Vivek', 'Sawant', 'vivek.sawant@gmail.com', '2003-02-28'),
(18, 'Riya', 'Shah', 'riya.shah@gmail.com', '2002-09-19'),
(19, 'Tanmay', 'Patil', 'tanmay.patil@gmail.com', '2003-05-13'),
(20, 'Meera', 'Joshi', 'meera.joshi@gmail.com', '2002-08-24');

-- 3. Insert at least 5 courses.
INSERT INTO Course (course_id, course_name, course_description, credits)
VALUES
(1, 'Python Programming', 'Learn Python programming.', 4),
(2, 'Database Management', 'Learn database concepts and SQL.', 3),
(3, 'Web Development', 'Learn how to create websites.', 4),
(4, 'Machine Learning', 'Learn machine learning basics.', 5),
(5, 'Java Programming', 'Learn Java programming.', 4);

INSERT INTO enrollment (enrollment_id, student_id, course_id, enrollment_date)
VALUES
(1, 1, 1, '2023-01-10'),
(2, 2, 2, '2023-01-12'),
(3, 3, 3, '2023-01-15'),
(4, 4, 4, '2023-01-18'),
(5, 5, 5, '2023-01-20');

INSERT INTO Payment (payment_id, student_id, amount, payment_date)
VALUES
(1, 1, 500.00, '2023-01-15'),
(2, 2, 300.00, '2023-01-17'),
(3, 3, 400.00, '2023-01-20'),
(4, 4, 600.00, '2023-01-22'),
(5, 5, 700.00, '2023-01-25');

-- 5. Perform CRUD operations.
INSERT INTO Student
(student_id, first_name, last_name, email, date_of_birth)
VALUES
(21, 'Shreya', 'Shinde', 'shreya@gmail.com', '2004-05-15');
-- Display all students
SELECT * FROM Student;
UPDATE Student
SET email = 'shreya123@gmail.com'
WHERE student_id = 21;
DELETE FROM Student
WHERE student_id = 21;

-- 6. Implement all types of JOINs covered in the assignment.
SELECT Student.first_name, Course.course_name
FROM Student
INNER JOIN Enrollment
ON Student.student_id = Enrollment.student_id
INNER JOIN Course
ON Enrollment.course_id = Course.course_id;

SELECT Student.first_name, Enrollment.course_id
FROM Student
LEFT JOIN Enrollment
ON Student.student_id = Enrollment.student_id;

SELECT Course.course_name, Enrollment.student_id
FROM Enrollment
RIGHT JOIN Course
ON Enrollment.course_id = Course.course_id;

-- 7. Generate a course-wise enrollment report.
SELECT Course.course_id, Course.course_name, COUNT(Enrollment.student_id) AS total_students
FROM Course
LEFT JOIN Enrollment
ON Course.course_id = Enrollment.course_id
GROUP BY Course.course_id, Course.course_name;

-- 8. Generate a student-wise marks report.
CREATE TABLE Marks (
    marks_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);
INSERT INTO Marks (marks_id, student_id, course_id, marks)
VALUES
(1, 1, 1, 85),
(2, 2, 2, 90),
(3, 3, 3, 78),
(4, 4, 4, 88),
(5, 5, 5, 92),
(6, 6, 1, 76),
(7, 7, 2, 81),
(8, 8, 3, 95);
SELECT Student.student_id, Student.first_name, Student.last_name, Course.course_name, Marks.marks
FROM Student
INNER JOIN Marks
ON Student.student_id = Marks.student_id
INNER JOIN Course
ON Marks.course_id = Course.course_id
ORDER BY Student.student_id;

-- 9. Generate a pending payment report.
SELECT Student.student_id, Student.first_name, Student.last_name, Student.email
FROM Student
LEFT JOIN Payment
ON Student.student_id = Payment.student_id
WHERE Payment.payment_id IS NULL;

-- 10. Create at least 2 SQL views.
CREATE VIEW Student_Details AS
SELECT student_id, first_name, last_name, email, date_of_birth
FROM Student;

SELECT * FROM Student_Details;

CREATE VIEW Course_Enrollment AS
SELECT Course.course_id, Course.course_name, COUNT(Enrollment.student_id) AS total_students
FROM Course
LEFT JOIN Enrollment
ON Course.course_id = Enrollment.course_id
GROUP BY Course.course_id, Course.course_name;

SELECT * FROM Course_Enrollment;