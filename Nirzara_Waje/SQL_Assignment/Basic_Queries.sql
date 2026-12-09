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