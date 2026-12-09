USE Streamline_Internship;
-- Task 7: Display all student records
SELECT * FROM Students;

-- Task 8: Display only student names and cities
SELECT student_name, city
FROM Students;

-- Task 9: Find students whose age is greater than 21
SELECT *
FROM Students
WHERE age > 21;

-- Task 10: Display students from Nashik
SELECT *
FROM Students
WHERE city = 'Nashik';

-- Task 11: Find students whose age is between 20 and 25
SELECT *
FROM Students
WHERE age BETWEEN 20 AND 25;

-- Task 12: Find students who belong to Nashik or Pune
SELECT *
FROM Students
WHERE city = 'Nashik' OR city = 'Pune';

-- Task 13: Find students whose names start with 'S'
SELECT *
FROM Students
WHERE student_name LIKE 'S%';

-- Task 14: Find students whose names end with 'a'
SELECT *
FROM Students
WHERE student_name LIKE '%a';

-- Task 15: Find students whose email contains 'gmail'
SELECT *
FROM Students
WHERE email LIKE '%gmail%';

-- Task 16: Display students whose age is not equal to 22
SELECT *
FROM Students
WHERE age <> 22;

-- Task 17: Find students using the IN operator
SELECT *
FROM Students
WHERE city IN ('Nashik', 'Pune', 'Thane');

-- Task 18: Find students using the NOT IN operator
SELECT *
FROM Students
WHERE city NOT IN ('Mumbai', 'Nagpur');

-- Task 19: Display records using the AND operator
SELECT *
FROM Students
WHERE city = 'Nashik' AND age >= 22;

-- Task 20: Display records using the OR operator
SELECT *
FROM Students
WHERE city = 'Mumbai' OR age < 21;

-- Task 21: Count the total number of students
SELECT COUNT(*) AS total_students
FROM Students;

-- Task 22: Find the maximum course fees
SELECT MAX(fees) AS max_course_fees
FROM Courses;

-- Task 23: Find the minimum course fees
SELECT MIN(fees) AS min_course_fees
FROM Courses;

-- Task 24: Calculate the average course fees
SELECT ROUND(AVG(fees), 2) AS avg_course_fees
FROM Courses;

-- Task 25: Calculate the total course fees
SELECT SUM(fees) AS total_course_fees
FROM Courses;

-- Task 26: Display students in ascending order of age
SELECT *
FROM Students
ORDER BY age ASC;

-- Task 27: Display students in descending order of joining date
SELECT *
FROM Students
ORDER BY joining_date DESC;

-- Task 28: Count students city-wise using GROUP BY
SELECT city, COUNT(*) AS student_count
FROM Students
GROUP BY city
ORDER BY student_count DESC;

-- Task 29: Display cities having more than 2 students using HAVING
SELECT city, COUNT(*) AS student_count
FROM Students
GROUP BY city
HAVING COUNT(*) > 2;

-- Task 30: Display the total number of enrollments for each course
SELECT c.course_id, c.course_name, COUNT(e.enrollment_id) AS total_enrollments
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_enrollments DESC;
