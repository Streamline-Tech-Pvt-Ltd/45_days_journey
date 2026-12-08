-- PART 2: SQL CONDITIONS AND OPERATORS

-- find students whose age is between 20 and 25
SELECT * FROM student WHERE age BETWEEN 20 AND 25;

-- find students who belong to nashik or pune
SELECT * FROM student WHERE city IN ('Nashik', 'Pune');

-- find students whose name starts with 'S'
SELECT * FROM student WHERE student_name LIKE 'S%';

-- find students whose name ends with 'a'
SELECT * FROM student WHERE student_name LIKE '%a';

-- find students whose email contains 'gmail'
SELECT * FROM student WHERE email LIKE '%gmail%';


-- display students whose age is not equal to 22
SELECT * FROM student WHERE age != 22;

-- find students using the in operator
SELECT * FROM student WHERE city IN ('Pune', 'Mumbai', 'Nashik');

-- find students using the not in operator
SELECT * FROM student WHERE city NOT IN ('Pune', 'Mumbai', 'Nashik');

-- display reccord using the and operator
SELECT * FROM student WHERE age > 20 AND city = 'Pune';

-- display record using the or operator
SELECT * FROM student WHERE age < 20 OR city = 'Mumbai';