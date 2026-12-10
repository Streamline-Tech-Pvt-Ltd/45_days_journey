USE Streamline_Internship;

-- Task 31: Display student names with their course names using INNER JOIN
SELECT s.student_name, c.course_name
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id  = c.course_id
ORDER BY s.student_name;

-- Task 32: Display all students, including those who have not enrolled in any course, using LEFT JOIN
SELECT s.student_id, s.student_name, c.course_name
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
LEFT JOIN Courses c ON e.course_id  = c.course_id
ORDER BY s.student_id;

-- Task 33: Display all courses, including courses with no enrolled students, using LEFT JOIN
SELECT c.course_id, c.course_name, s.student_name
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id  = e.course_id
LEFT JOIN Students s ON e.student_id = s.student_id
ORDER BY c.course_id;

-- Task 34: Display student names, course names, and payment status
SELECT s.student_name, c.course_name, e.payment_status
FROM Enrollments e
INNER JOIN Students s ON e.student_id = s.student_id
INNER JOIN Courses c ON e.course_id  = c.course_id
ORDER BY e.payment_status, s.student_name;

-- Task 35: Find students who have not enrolled in any course
SELECT s.student_id, s.student_name, s.email, s.city
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- Task 36: Find students who scored more than the average marks
SELECT s.student_id, s.student_name, c.course_name, e.marks
FROM Enrollments e
INNER JOIN Students s ON e.student_id = s.student_id
INNER JOIN Courses c ON e.course_id  = c.course_id
WHERE e.marks > (SELECT AVG(marks) FROM Enrollments)
ORDER BY e.marks DESC;

-- Task 37: Find the course having the highest fees using a subquery
SELECT course_id, course_name, duration, fees
FROM Courses
WHERE fees = (SELECT MAX(fees) FROM Courses);

-- Task 38: Find students enrolled in a course named 'Python'
SELECT s.student_id, s.student_name, s.email, s.city, e.marks
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
WHERE e.course_id = (
    SELECT course_id
    FROM Courses
    WHERE course_name = 'Python'
);
