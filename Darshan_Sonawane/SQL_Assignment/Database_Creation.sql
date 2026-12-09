--  Create the database
CREATE DATABASE Streamline_Internship;

-- Select the database.
USE Streamline_Internship;

-- Create the table Student
CREATE Table Student(
    Student_id INT PRIMARY KEY,
    Student_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    age INT,
    join_date DATE
);


-- create the table Course
CREATE Table Course(
    Course_id INT PRIMARY KEY,
    Course_name VARCHAR(100),
    duration INT,
    fees DECIMAL(10,2)
);

-- create the table Enrollment
CREATE Table Enrollment(
    Enrollment_id INT PRIMARY KEY,
    Student_id INT,
    Course_id INT,
    payment_status VARCHAR(20),
    marks INT
);
