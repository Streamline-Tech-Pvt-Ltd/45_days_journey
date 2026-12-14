UPDATE Enrollments
SET course_id = CASE
    WHEN course_id = 101 THEN 1
    WHEN course_id = 102 THEN 2
    WHEN course_id = 103 THEN 3
END
WHERE enrollment_id BETWEEN 1 AND 15
AND course_id IN (101, 102, 103);

-- 31. Display student names with their course names using INNER JOIN.
SELECT students.student_name, courses.course_name
FROM Students
INNER JOIN enrollments ON students.student_id = enrollments.student_id
INNER JOIN courses ON enrollments.course_id = courses.course_id;

-- 32. Display all students, including those who have not enrolled in any course, using LEFT JOIN
SELECT students.student_id, students.student_name
FROM Students
LEFT JOIN enrollments on students.student_id = enrollments.student_id;

-- 33. Display all courses, including courses with no enrolled students, using LEFT JOIN.
SELECT courses.course_id, courses.course_name
FROM courses
LEFT JOIN enrollments on courses.course_id = enrollments.course_id;

-- 34. Display student names, course names, and payment status.
SELECT students.student_name, courses.course_name, enrollments.payment_status
from students
inner join enrollments on students.student_id = enrollments.student_id
inner join courses on enrollments.course_id = courses.course_id;


-- 35. Find students who have not enrolled in any course
SELECT students.student_id, students.student_name
FROM Students
LEFT JOIN enrollments on students.student_id = enrollments.student_id
where enrollments.student_id is null;

-- 36. Find students who scored more than the average marks.
select students.student_name, enrollments.marks 
from students
inner join enrollments on students.student_id = enrollments.student_id
where enrollments.marks > (select avg(marks) as average_marks from enrollments);

-- 37. Find the course having the highest fees using a subquery.
select * from courses
where fees = (select max(fees) from courses);

-- 38. Find students enrolled in a course named 'Python'.
select * from courses where course_name = 'Python Programming';




