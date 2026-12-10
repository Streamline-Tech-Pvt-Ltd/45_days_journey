-- Task 1:Create the database
CREATE DATABASE IF NOT EXISTS Streamline_Internship;

-- Task 2:Select the database.
USE Streamline_Internship;

-- Task 3:Create all three tables
CREATE TABLE Students (
    student_id   INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email        VARCHAR(100),
    city         VARCHAR(50),
    age          INT,
    joining_date DATE
);

CREATE TABLE Courses (
    course_id   INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    duration    INT,            -- Duration in months
    fees        DECIMAL(10, 2)
);