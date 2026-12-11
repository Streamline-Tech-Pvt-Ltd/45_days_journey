-- PART 5: ADVANCED SQL AND DATABASE MANAGEMENT

-- Update a student's city.
UPDATE student SET city = 'Pune' WHERE student_id = 1;

-- Update a student's email.
UPDATE student SET email = 'rahul123@gmail.com' WHERE student_id = 1;

-- Increase course fees by 10%.
UPDATE course SET fees = fees * 1.10;

-- Delete an enrollment record.
DELETE FROM enrollment WHERE enrollment_id = 1001;

-- Create a VIEW to display student and course details.
CREATE VIEW student_course_details AS
SELECT student.student_id, student.student_name, course.course_name, enrollment.marks, enrollment.payment_status
FROM student
INNER JOIN enrollment
    ON student.student_id = enrollment.student_id
INNER JOIN course
    ON enrollment.course_id = course.course_id;
    
SELECT * FROM student_course_details;

-- Create an INDEX on the student email column.
CREATE INDEX idx_student_email ON student(email);

SHOW INDEX FROM student;


-- Create a transaction using COMMIT
START TRANSACTION;

UPDATE student
SET city = 'Nashik'
WHERE student_id = 1;

ROLLBACK;

-- Create a transaction using ROLLBACK.
START TRANSACTION;

UPDATE student
SET city = 'Nashik'
WHERE student_id = 1;

ROLLBACK;



-- Explain the difference between DELETE, DROP, and TRUNCATE.
-- DELETE: Removes selected records from a table.
-- DROP: Removes the complete table, including its structure.
-- TRUNCATE: Removes all records but keeps the table structure.