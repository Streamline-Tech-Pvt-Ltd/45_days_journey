-- PART 4: JOINS AND SUBQUERIES

-- 1. Display student names with their course names using INNER JOIN.
select student.Student_name, course.Course_name
from student 
inner join enrollment on student.Student_id = enrollment.Student_id
inner join course on enrollment.Course_id = course.Course_id;

-- 2. Display all students, including those who have not enrolled in any course, using LEFT JOIN
select student.Student_name, enrollment.course_id
from student
left join enrollment on student.Student_id = enrollment.Student_id;

-- 3.Display all courses, including courses with no enrolled students, using LEFT JOIN.
select course.Course_name, enrollment.course_id
from course
left join enrollment on course.Course_id = enrollment.Course_id;

-- 4. Display student names, course names, and payment status.
select student.Student_name,course.Course_name,enrollment.payment_status
from  student
inner join enrollment on student.Student_id = enrollment.Student_id
inner join course on enrollment.Course_id = course.Course_id;

-- 5. Find students who have not enrolled in any course
select student.Student_name,enrollment.Student_id
from student
left join enrollment on student.Student_id = enrollment.Student_id 
where enrollment.Student_id is null;

-- 6. Find students who scored more than the average marks.
select student.Student_name,enrollment.marks
from student
inner join enrollment on student.Student_id = enrollment.Student_id
where  enrollment.marks > (select avg(marks) from enrollment);

-- 7. Find the course having the highest fees using a subquery
select * from course where fees = (select max(fees) from course);

-- 8. Find students enrolled in a course named 'Python Programming'
select * from course where Course_name = 'Python Programming';