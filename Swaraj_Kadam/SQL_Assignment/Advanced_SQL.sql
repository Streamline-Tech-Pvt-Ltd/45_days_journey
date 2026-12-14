USE Streamline_Internship;

-- 39.1 Update a student's city
UPDATE Students
SET city = 'Pune'
WHERE student_id = 1;

SELECT student_id, student_name, city FROM Students WHERE student_id = 1;

-- 39.2 Update a student's email
UPDATE Students
SET email = 'rohan.k@gmail.com'
WHERE student_id = 4;

SELECT student_id, student_name, email FROM Students WHERE student_id = 4;

-- 39.3 Increase course fees by 10%
UPDATE Courses
SET fees = ROUND(fees * 1.10, 2)
WHERE course_id > 0;

SELECT course_id, course_name, fees FROM Courses;

-- 39.4 Delete an enrollment record
DELETE FROM Enrollments
WHERE enrollment_id = 1015;

SELECT * FROM Enrollments WHERE enrollment_id = 1015;

-- 40.1 Create a VIEW to display student and course details
CREATE OR REPLACE VIEW vw_student_course_details AS
SELECT
    s.student_id,
    s.student_name,
    s.email,
    s.city,
    c.course_name,
    c.duration AS duration_months,
    c.fees,
    e.payment_status,
    e.marks
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c     ON e.course_id  = c.course_id;

SELECT * FROM vw_student_course_details;

-- 40.2 Create an INDEX on the student email column
CREATE INDEX idx_students_email
ON Students (email);

SHOW INDEX FROM Students;

-- 40.3 Create a transaction using COMMIT and ROLLBACK
START TRANSACTION;
UPDATE Enrollments
SET payment_status = 'Paid'
WHERE enrollment_id = 1004;

SELECT enrollment_id, payment_status FROM Enrollments WHERE enrollment_id = 1004;
ROLLBACK;

SELECT enrollment_id, payment_status FROM Enrollments WHERE enrollment_id = 1004;

START TRANSACTION;
UPDATE Enrollments
SET payment_status = 'Paid'
WHERE enrollment_id = 1004;
COMMIT;

SELECT enrollment_id, payment_status FROM Enrollments WHERE enrollment_id = 1004;
