USE Streamline_Internship;
-- PART 5: ADVANCED SQL AND DATABASE MANAGEMENT

-- 39. Perform the following operations:

-- • Update a student's city.
UPDATE Students SET city = 'Mumbai' WHERE student_id = 1;

-- • Update a student's email.
UPDATE Students
SET
    email = 'newaarav@gmail.com'
WHERE
    student_id = 1;

-- • Increase course fees by 10%.
UPDATE Courses SET fees = fees * 1.10;

-- • Delete an enrollment record.
DELETE FROM Enrollments WHERE enrollment_id = 1;

-- 40. Demonstrate the following:

-- • Create a VIEW to display student and course details.
CREATE VIEW Student_Course_View AS
SELECT Students.student_name, Courses.course_name, Enrollments.payment_status, Enrollments.marks
FROM
    Students
    INNER JOIN Enrollments ON Students.student_id = Enrollments.student_id
    INNER JOIN Courses ON Enrollments.course_id = Courses.course_id;

-- Display View
SELECT * FROM Student_Course_View;

-- • Create an INDEX on the student email column.
CREATE INDEX idx_student_email ON Students (email);

-- • Create a transaction using COMMIT and ROLLBACK.
START TRANSACTION;

UPDATE Students SET city = 'Pune' WHERE student_id = 2;

COMMIT;

START TRANSACTION;

DELETE FROM Enrollments WHERE enrollment_id = 15;

ROLLBACK;

-- • Explain the difference between DELETE, DROP, and TRUNCATE.

-- DELETE: Deletes selected records
--DELETE FROM EnrollmentsWHERE enrollment_id = 15;

-- DROP: Deletes the complete table structure and data
-- DROP TABLE table_name;

-- TRUNCATE: Deletes all records but keeps the table structure
-- TRUNCATE TABLE table_name;