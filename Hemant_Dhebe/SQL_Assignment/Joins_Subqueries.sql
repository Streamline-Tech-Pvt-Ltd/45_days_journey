-- 31. Display student names with their course names using INNER JOIN.
SELECT students.student_name, courses.course_name
FROM Students
INNER JOIN enrollments ON students.student_id = enrollments.student_id
INNER JOIN courses on enrollments.course_id = courses.course_id;
