--Task 1
CREATE DATABASE Streamline_Internship;

--Task 2
USE Streamline_Internship;

--Task 3
create table Students(
    student_id int primary key,
    student_name varchar(100),
    email varchar(100),
    city varchar(50),
    age int,
    joining_date DATE
);

create table if not exists Courses(
    course_id int primary key,
    course_name varchar(100),
    duration int,
    fees decimal(10,2)
);

create table if not exists Enrollments(
    enrollment_id int primary key,
    student_id int,
    course_id int,
    payment_status varchar(20),
    marks int
);

show tables;