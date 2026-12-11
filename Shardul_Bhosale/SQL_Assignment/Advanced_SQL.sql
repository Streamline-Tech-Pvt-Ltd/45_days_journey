use streamline_internship;

--Task 39
--a
update students
set city='mumbai'
where student_id=10;

--b
update students
set email='rohan.mehta@example.com'
where student_id=10;

--c
update courses
set fees = fees*1.1;

--d
delete from enrollments
where enrollment_id=15;

--Task 40