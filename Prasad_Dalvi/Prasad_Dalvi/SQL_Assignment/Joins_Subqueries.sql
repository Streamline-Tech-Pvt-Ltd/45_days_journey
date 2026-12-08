SELECT Students.student_name, Courses.course_name
FROM Enrollments
INNER JOIN Students ON Enrollments.student_id = Students.student_id
INNER JOIN Courses ON Enrollments.course_id = Courses.course_id;

SELECT Students.student_name, Enrollments.course_id
FROM Students
LEFT JOIN Enrollments ON Students.student_id = Enrollments.student_id;

SELECT Courses.course_name, Enrollments.student_id
FROM Courses
LEFT JOIN Enrollments ON Courses.course_id = Enrollments.course_id;

SELECT Students.student_name, Courses.course_name, Enrollments.payment_status
FROM Enrollments
INNER JOIN Students ON Enrollments.student_id = Students.student_id
INNER JOIN Courses ON Enrollments.course_id = Courses.course_id;

SELECT student_name 
FROM Students 
WHERE student_id NOT IN (SELECT DISTINCT student_id FROM Enrollments);

SELECT DISTINCT Students.student_name, Enrollments.marks
FROM Students
INNER JOIN Enrollments ON Students.student_id = Enrollments.student_id
WHERE Enrollments.marks > (SELECT AVG(marks) FROM Enrollments);

SELECT * FROM Courses 
WHERE fees = (SELECT MAX(fees) FROM Courses);

SELECT Students.student_name
FROM Students
INNER JOIN Enrollments ON Students.student_id = Enrollments.student_id
INNER JOIN Courses ON Enrollments.course_id = Courses.course_id
WHERE Courses.course_name = 'Python';
