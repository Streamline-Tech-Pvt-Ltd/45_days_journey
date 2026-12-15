--PART 1: DATABASE CREATION AND BASIC SQL

#create the database
create DATABASE Streamline_Internship;

USE Streamline_Internship;

#student table
CREATE TABLE Students (
    student_id INT primary key,
    student_name varchar(100),
    email varchar(100),
    city varchar(50),
    age INT,
    joining_date DATE
);

#courses table
create table Courses (
    course_id INT PRIMARY KEY,
    course_name varchar(100),
    duration INT,
    fees Decimal(10,2)
);

#enrollments table
create table Enrollments (
    enrollment_id INT primary KEY,
    student_id INT,
    course_id INT,
    payment_status varchar(20),
    marks int
);

show tables;