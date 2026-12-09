SELECT COUNT(*) AS total_students FROM Students;

SELECT MAX(fees) AS max_fees FROM Courses;

SELECT MIN(fees) AS min_fees FROM Courses;

SELECT AVG(fees) AS average_fees FROM Courses;

SELECT SUM(fees) AS total_fees FROM Courses;

SELECT * FROM Students ORDER BY age ASC;

SELECT * FROM Students ORDER BY joining_date DESC;

SELECT city, COUNT(*) AS student_count 
FROM Students 
GROUP BY city;

SELECT city, COUNT(*) AS student_count 
FROM Students 
GROUP BY city 
HAVING COUNT(*) > 2;

SELECT course_id, COUNT(*) AS total_enrollments 
FROM Enrollments 
GROUP BY course_id;
