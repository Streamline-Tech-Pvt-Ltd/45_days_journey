use streamline_internship;

--Task 9
select * from students
where age > 21;

--Task 10
select * from students 
where city='nashik';

--Task 11
select * from students
where age between 20 and 25;

--Task 12
select * from  students
where city='Nashik' or city='Pune';

--Task 13
select * from students
where student_name like 'S%';

--Task 14
select * from students
where student_name like '%a';

--Task 15
select * from students
where email like '%@gmail.com';

--Task 16
select * from students
where age <>22;

--Task 17
select * from students
where city in('Nashik','pune');

--Task 18
select * from students
where city not in ('nashik','pune');

--Task 19
select * from students
where age>21 and city='nashik';

--Task 20
select * from students
where city='nashik' or age >23;

--Task 21
select count(*) as total_students
from students;

--Task 22
select max(fees) as maximum_fees
from courses;

--Task 23
select min(fees) as minimum_fees
from courses;

--Task 24
select avg(fees) as average_fees
from courses;

--Task 25
select sum(fees) as total_course_fees
from courses;

--Task 26
select * from students 
order by age asc;

--Task 27
select * from students
order by joining_date desc;

--Task 28
select city,count(*) as total_students
from students
group by city;

--Task 29
select  city,count(*) as total_students
from students
group by city
having count(*)>2;

--Task 30
SELECT c.course_name, COUNT(e.enrollment_id) AS Total_Enrollments
FROM Courses c
LEFT JOIN Enrollments e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;