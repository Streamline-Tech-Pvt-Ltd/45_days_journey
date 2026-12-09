UPDATE Students
SET city = 'Pune'
WHERE student_id = 1;

UPDATE Students
SET email = 'sagarpatil12@gmail.com'
WHERE student_id = 1;

UPDATE Courses
SET fees = fees * 1.10
WHERE course_id = 101;

DELETE FROM Enrollments
WHERE enrollment_id = 15;


CREATE VIEW Student_Course_View AS
SELECT Students.student_name, Students.city, Courses.course_name, Courses.fees
FROM Enrollments
INNER JOIN Students ON Enrollments.student_id = Students.student_id
INNER JOIN Courses ON Enrollments.course_id = Courses.course_id;


SELECT * FROM Student_Course_View;


CREATE INDEX idx_student_email ON Students(email);


START TRANSACTION;
DELETE FROM Enrollments WHERE enrollment_id = 14;
ROLLBACK;

START TRANSACTION;
UPDATE Students SET age = 23 WHERE student_id = 1;
COMMIT; 