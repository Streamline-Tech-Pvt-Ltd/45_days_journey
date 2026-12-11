-- MINI PROJECT: STUDENT COURSE MANAGEMENT SYSTEM
-- Objective: Design a relational database to manage students, courses, enrollments, and payments.
-- Project Requirements


-- 1. Create a minimum of 3 related tables.
-- 4. Use Primary Key and Foreign Key constraints.
create table Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DateOfBirth DATE,
    Email VARCHAR(100)
);
create table Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    Credits INT
);
create table Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    Marks INT NOT NULL,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);
create table Payments (
    PaymentID INT PRIMARY KEY,
    StudentID INT,
    Amount DECIMAL(10, 2),
    PaymentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);


-- 2. Insert at least 20 student records.
INSERT INTO Students (StudentID, FirstName, LastName, DateOfBirth, Email)
VALUES
(1, 'Darshan', 'Sonawane', '2005-05-15', 'darshan@gmail.com'),
(2, 'Rahul', 'Patil', '2004-08-21', 'rahul.patil@gmail.com'),
(3, 'Priya', 'Sharma', '2005-02-10', 'priya.sharma@gmail.com'),
(4, 'Amit', 'Deshmukh', '2004-11-05', 'amit.deshmukh@gmail.com'),
(5, 'Sneha', 'Kulkarni', '2005-07-19', 'sneha.kulkarni@gmail.com'),
(6, 'Rohit', 'Jadhav', '2004-03-25', 'rohit.jadhav@gmail.com'),
(7, 'Pooja', 'Patil', '2005-09-12', 'pooja.patil@gmail.com'),
(8, 'Akash', 'Shinde', '2004-06-30', 'akash.shinde@gmail.com'),
(9, 'Neha', 'Joshi', '2005-01-18', 'neha.joshi@gmail.com'),
(10, 'Karan', 'More', '2004-12-14', 'karan.more@gmail.com'),
(11, 'Anjali', 'Pawar', '2005-04-22', 'anjali.pawar@gmail.com'),
(12, 'Sahil', 'Kadam', '2004-10-08', 'sahil.kadam@gmail.com'),
(13, 'Snehal', 'Chavan', '2005-06-17', 'snehal.chavan@gmail.com'),
(14, 'Omkar', 'Gaikwad', '2004-02-28', 'omkar.gaikwad@gmail.com'),
(15, 'Riya', 'Desai', '2005-08-09', 'riya.desai@gmail.com'),
(16, 'Vikas', 'Bhosale', '2004-05-11', 'vikas.bhosale@gmail.com'),
(17, 'Komal', 'Shah', '2005-03-16', 'komal.shah@gmail.com'),
(18, 'Nikhil', 'Wagh', '2004-09-23', 'nikhil.wagh@gmail.com'),
(19, 'Aarti', 'More', '2005-11-27', 'aarti.more@gmail.com'),
(20, 'Sanket', 'Thakur', '2004-07-04', 'sanket.thakur@gmail.com');



-- 3. Insert at least 5 courses.
INSERT INTO Courses (CourseID, CourseName, Credits)
VALUES
(1, 'Python Programming', 4),
(2, 'Data Science', 5),
(3, 'Database Management System', 4),
(4, 'Web Development', 5),
(5, 'Machine Learning', 5),
(6, 'Artificial Intelligence', 4),
(7, 'Cloud Computing', 3),
(8, 'Computer Networks', 4),
(9, 'Cyber Security', 3),
(10, 'Software Engineering', 4);


-- Add related records so the JOIN queries return sample results.
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate, Marks)
VALUES
(101, 1, 1, '2025-01-10', 88),
(102, 2, 2, '2025-01-11', 92),
(103, 3, 3, '2025-01-12', 85),
(104, 4, 4, '2025-01-13', 79),
(105, 5, 5, '2025-01-14', 95);


INSERT INTO Payments (PaymentID, StudentID, Amount, PaymentDate)
VALUES
(101, 1, 150.00, '2025-01-15'),
(102, 2, 175.00, '2025-01-16');




-- 5. Perform CRUD operations on the tables.
-- Create: add sample records to each table.
INSERT INTO Students (StudentID, FirstName, LastName, DateOfBirth, Email)
VALUES (21, 'Test', 'Student', '2005-01-15', 'test.student@example.com');

INSERT INTO Courses (CourseID, CourseName, Credits)
VALUES (11, 'SQL Fundamentals', 3);

INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate, Marks)
VALUES (1, 21, 11, '2025-01-15', 90);

INSERT INTO Payments (PaymentID, StudentID, Amount, PaymentDate)
VALUES (1, 21, 150.00, '2025-01-15');

-- Read: view the records in each table.
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Enrollments;
SELECT * FROM Payments;



-- Update: change the sample student's email, course credits,
-- enrollment date, and payment amount.
UPDATE Students SET Email = 'updated.student@example.com' WHERE StudentID = 21;

UPDATE Courses SET Credits = 4 WHERE CourseID = 11;

UPDATE Enrollments SET EnrollmentDate = '2025-01-20', Marks = 94 WHERE EnrollmentID = 1;

UPDATE Payments SET Amount = 175.00 WHERE PaymentID = 1;

-- Delete: remove the sample records (delete dependent rows first).
DELETE FROM Payments WHERE PaymentID = 1;
DELETE FROM Enrollments WHERE EnrollmentID = 1;
DELETE FROM Courses WHERE CourseID = 11;
DELETE FROM Students WHERE StudentID = 21;




-- 6. Implement all types of JOINs covered in the assignment.
-- INNER JOIN: show students and courses for existing enrollments.
SELECT Students.StudentID, Students.FirstName, Students.LastName, Courses.CourseName, Enrollments.EnrollmentDate
FROM Students
INNER JOIN Enrollments
    ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses
    ON Enrollments.CourseID = Courses.CourseID;

-- LEFT JOIN: show every student, including students without enrollments.
SELECT Students.StudentID, Students.FirstName, Students.LastName, Courses.CourseName
FROM Students
LEFT JOIN Enrollments
    ON Students.StudentID = Enrollments.StudentID
LEFT JOIN Courses
    ON Enrollments.CourseID = Courses.CourseID;

-- LEFT JOIN: show every course, including courses without enrollments.
SELECT Courses.CourseID, Courses.CourseName, Students.FirstName, Students.LastName
FROM Courses
LEFT JOIN Enrollments
    ON Courses.CourseID = Enrollments.CourseID
LEFT JOIN Students
    ON Enrollments.StudentID = Students.StudentID;

-- LEFT JOIN: show every student and any payments they have made.
SELECT Students.StudentID, Students.FirstName, Students.LastName, Payments.Amount, Payments.PaymentDate
FROM Students
LEFT JOIN Payments
    ON Students.StudentID = Payments.StudentID;



-- 7. Generate a course-wise enrollment report.
SELECT Courses.CourseID, Courses.CourseName, Courses.Credits, COUNT(Enrollments.EnrollmentID) AS EnrollmentCount
FROM Courses
LEFT JOIN Enrollments
    ON Courses.CourseID = Enrollments.CourseID
GROUP BY Courses.CourseID, Courses.CourseName, Courses.Credits
ORDER BY Courses.CourseName;


-- 8. Generate a student-wise marks report.
SELECT Students.StudentID, Students.FirstName, Students.LastName, Courses.CourseName, Enrollments.Marks
FROM Students
LEFT JOIN Enrollments
    ON Students.StudentID = Enrollments.StudentID
LEFT JOIN Courses
    ON Enrollments.CourseID = Courses.CourseID
ORDER BY Students.StudentID, Courses.CourseName;

-- 9. Generate a pending payment report.
-- A payment is considered pending when no payment record exists for the student.
SELECT Students.StudentID, Students.FirstName, Students.LastName, 'Pending' AS PaymentStatus
FROM Students
LEFT JOIN Payments
    ON Students.StudentID = Payments.StudentID
WHERE Payments.PaymentID IS NULL
ORDER BY Students.StudentID;



-- 10. Create at least 2 SQL views.
CREATE VIEW StudentCourse AS
SELECT Students.StudentID, Students.FirstName, Courses.CourseName
FROM Students
INNER JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses
ON Enrollments.CourseID = Courses.CourseID;


SELECT * FROM StudentCourse;

CREATE VIEW StudentPayment AS
SELECT Students.StudentID, Students.FirstName, Payments.Amount, Payments.PaymentDate
FROM Students
LEFT JOIN Payments
ON Students.StudentID = Payments.StudentID;

SELECT * FROM StudentPayment;