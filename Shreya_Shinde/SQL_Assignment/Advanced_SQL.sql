-- 39. Perform the following operations:
-- • Update a student's city.
SELECT * FROM students;
UPDATE students
SET city = 'pune'
WHERE student_id = 1;

-- • Update a student's email.
UPDATE students
SET student_name = 'Shreya' , email = 'shreya@email.com'
where student_id = 5;

-- • Increase course fees by 10%
UPDATE courses
SET fees = fees * 1.10
where course_id = 0;

-- • Delete an enrollment record.
DELETE FROM enrollments
where enrollment_id > 0;

-- 40. Demonstrate the following:
-- • Create a VIEW to display student and course details.
CREATE VIEW student_course AS
select students.student_id, students.student_name, courses.course_name
from students
inner join enrollments on students.student_id = enrollments.student_id
inner join courses on enrollments.course_id = courses.course_id;  

select * from student_course;

SELECT * FROM Enrollments;
INSERT INTO Enrollments
(enrollment_id, student_id, course_id, payment_status, marks)
VALUES
(1, 1, 1, 'Paid', 85),
(2, 1, 2, 'Pending', 76),
(3, 2, 3, 'Paid', 84),
(4, 2, 2, 'Pending', 78),
(5, 3, 1, 'Paid', 91);

-- • Create an INDEX on the student email column.
CREATE INDEX idx_email ON students(email);

--  Create a transaction using COMMIT and ROLLBACK
commit;
rollback;

-- • Explain the difference between DELETE, DROP, and TRUNCATE
-- DELETE is used to delete specific records or all records from a table
-- DROP is used to delete the entire table, including its structure and data
-- TRUNCATE removes all rows from a table, but keeps the table structure
