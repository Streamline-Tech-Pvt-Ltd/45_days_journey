use Streamline_Internship;

--PART 4: JOINS AND SUBQUERIES

--31. Display student names with their course names using INNER JOIN.
SELECT Students.student_name, Courses.course_name
FROM
    Students
    INNER JOIN Enrollments ON Students.student_id = Enrollments.student_id
    INNER JOIN Courses ON Enrollments.course_id = Courses.course_id;

--32. Display all students, including those who have not enrolled in any course, using LEFT JOIN.
SELECT Students.student_name, Enrollments.course_id
FROM Students
    LEFT JOIN Enrollments ON Students.student_id = Enrollments.student_id;

--33. Display all courses, including courses with no enrolled students, using LEFT JOIN.
SELECT Courses.course_name, Enrollments.student_id
FROM Courses
    LEFT JOIN Enrollments ON Courses.course_id = Enrollments.course_id;

--34. Display student names, course names, and payment status.
SELECT Students.student_name, Courses.course_name, Enrollments.payment_status
FROM
    Students
    INNER JOIN Enrollments ON Students.student_id = Enrollments.student_id
    INNER JOIN Courses ON Enrollments.course_id = Courses.course_id;

--35. Find students who have not enrolled in any course.
SELECT Students.*
FROM Students
    LEFT JOIN Enrollments ON Students.student_id = Enrollments.student_id
WHERE
    Enrollments.student_id IS NULL;

--36. Find students who scored more than the average marks.
SELECT Students.student_name, Enrollments.marks
FROM Students
    INNER JOIN Enrollments ON Students.student_id = Enrollments.student_id
WHERE
    Enrollments.marks > (
        SELECT AVG(marks)
        FROM Enrollments
    );

--37. Find the course having the highest fees using a subquery.
SELECT * FROM Courses WHERE fees = ( SELECT MAX(fees) FROM Courses );

--38. Find students enrolled in a course named 'Python'.
SELECT Students.student_name, Courses.course_name
FROM
    Students
    INNER JOIN Enrollments ON Students.student_id = Enrollments.student_id
    INNER JOIN Courses ON Enrollments.course_id = Courses.course_id
WHERE
    Courses.course_name = 'Python';