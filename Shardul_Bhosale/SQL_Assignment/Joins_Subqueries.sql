use streamline_internship;

--Task 31
select s.student_name, c.course_name
from students s
inner join enrollments e on s.student_id = e.student_id
inner join courses c on e.course_id = c.course_id;

--Task 32
select s.student_name, c.course_name
from students s
left join enrollments e on s.student_id = e.student_id
left join courses c on e.course_id = c.course_id;

--Task 33
select c.course_name, s.student_name
from courses c
left join enrollments e on c.course_id = e.course_id
left join students s on e.student_id = s.student_id;

--Task 34
select s.student_name, c.course_name, e.payment_status
from students s
inner join enrollments e on s.student_id = e.student_id
inner join courses c on e.course_id = c.course_id

--Task 35
select s.student_id, s.student_name
from students s
left join enrollments e on s.student_id = e.student_id
where e.enrollment_id is null;

--Task 36
select s.student_name, e.marks
from students s
inner join enrollments e on s.student_id = e.student_id
where e.marks > (
    select avg(marks) from enrollments
);

--Task 37
select course_name, fees
from courses
where fees=(
    select max(fees) from courses
);

--Task 38