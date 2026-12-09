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