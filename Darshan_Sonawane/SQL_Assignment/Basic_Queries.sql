USE Streamline_Internship;
-- PART 2: SQL CONDITIONS AND OPERATORS

-- 1.find students whose age is between 20 and 25
SELECT * FROM student WHERE age BETWEEN 20 AND 25;


-- 2.find students who belong to nashik or pune
SELECT * FROM student WHERE city IN ('Nashik', 'Pune');

-- 3.find students whose name starts with 'S'
SELECT * FROM student WHERE student_name LIKE 'S%';

-- 4.find students whose name ends with 'a'
SELECT * FROM student WHERE student_name LIKE '%a';

-- 5.find students whose email contains 'gmail'
SELECT * FROM student WHERE email LIKE '%gmail%';


-- 6.display students whose age is not equal to 22
SELECT * FROM student WHERE age != 22;

-- 7.find students using the in operator
SELECT * FROM student WHERE city IN ('Pune', 'Mumbai', 'Nashik');

-- 8.find students using the not in operator
SELECT * FROM student WHERE city NOT IN ('Pune', 'Mumbai', 'Nashik');

-- 9.display reccord using the and operator
SELECT * FROM student WHERE age > 20 AND city = 'Pune';

-- 10.display record using the or operator
SELECT * FROM student WHERE age < 20 OR city = 'Mumbai';



-- PART 3: SQL FUNCTIONS AND GROUPING

--  1.Count the total number of students
select count('id') AS total_student from student;

-- 2. Find the maximum course fees
select max(fees) as max_fee from course;

-- 3.Find the minimum course fees
select min(fees) as min_fees from course;

-- 4. Calculate the average course fees
select avg(fees) as avg_fees from course;

-- 5.Calculate the total course fees.
select sum(fees) as total_fee from course;

-- 6.Display students in ascending order of age
select * from student order by age asc;

-- 7.Display students in descending order of joining date
select * from student order by join_date desc;

-- 8.Count students city-wise using GROUP BY.
select city,count(city) as city_count from student group by city;

-- 9. Display cities having more than 2 students using HAVING
select city, count(city) as count from student group by city having count(city) > 2;

-- 10.Display the total number of enrollments for each course
select course_id, count(course_id) as total_enrollment from enrollment group by Course_id;