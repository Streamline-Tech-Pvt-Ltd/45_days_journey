-- 1. Create the database.
CREATE DATABASE StremlineTech;

-- 2. Select the database.
USE StremlineTech;

-- 3. Create all three tables.
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    age INT,
    Joining_date DATE
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    duration INT,
    fees DECIMAL(10, 2)
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    payment_status VARCHAR(20),
    marks INT
);    