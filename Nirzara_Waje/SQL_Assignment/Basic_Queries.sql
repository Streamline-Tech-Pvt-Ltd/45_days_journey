use Streamline_Internship;

--7. Display all student records
select * from Students;
;
--8. Display only student names and cities.
select student_name, city from Students;

--9. Find students whose age is greater than 21.
select * from Students where age > 21;

--10. Display students from Nashik.
select * from students where city = 'Nashik';

--PART 2: SQL CONDITIONS AND OPERATORS

--11. Find students whose age is between 20 and 25.
select * from students where age between 20 and 25;

--12. Find students who belong to Nashik or Pune.
select * from Students where city in ('Nashik', 'Pune');

--13. Find students whose names start with 'S'.
select * from Students where student_name LIKE 's%';

--14. Find students whose names end with 'a'.
select * from Students where student_name like '%a';

--15. Find students whose email contains 'gmail'.
select * from Students where email like '%gmail%';

--16. Display students whose age is not equal to 22.
select * from Students where age != 22;

select * from Students where age <> 22;

--17. Find students using the IN operator.
select * from Students where city in ('Pune', 'Mumbai', 'Nashik');

--18. Find students using the NOT IN operator.
select *
from Students
where
    city not in('Pune', 'Mumbai', 'Nashik');

--19. Display records using the AND operator.
select * from Students where city = 'Nashik' and age > 21;

--20. Display records using the OR operator.
select * from Students where city = 'Pune' or age > 21;

--PART 3: SQL FUNCTIONS AND GROUPING

--21. Count the total number of students.
select count(*) as total_students from Students;

--22. Find the maximum course fees.
select max(fees) as maximum_fees from Courses;

--23. Find the minimum course fees.
SELECT min(fees) as minimum_fees from Courses;

--24. Calculate the average course fees.
SELECT avg(fees) as average_fees from Courses;

--25. Calculate the total course fees.
SELECT sum(fees) as total_fees from Courses;

--26. Display students in ascending order of age.
select * from Students order by age asc;

--27. Display students in descending order of joining date.
select * from Students order by joining_date desc;

--28. Count students city-wise using GROUP BY.
select city, count(*) as total_students from Students group by city;

--29. Display cities having more than 2 students using HAVING.
select city, count(*) as total_students
from Students
group by
    city
having
    count(*) > 2;

--30. Display the total number of enrollments for each course.
select course_id, count(*) as total_enrollments
from Enrollments
group by
    course_id;