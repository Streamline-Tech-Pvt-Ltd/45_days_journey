SELECT * FROM Students WHERE age BETWEEN 20 AND 25;

SELECT * FROM Students WHERE city = 'Nashik' OR city = 'Pune';

SELECT * FROM Students WHERE student_name LIKE 'S%';

SELECT * FROM Students WHERE student_name LIKE '%a';

SELECT * FROM Students WHERE email LIKE '%gmail%';

SELECT * FROM Students WHERE age != 22;

SELECT * FROM Students WHERE city IN ('Nashik', 'Mumbai');

SELECT * FROM Students WHERE city NOT IN ('Nashik', 'Pune');

SELECT * FROM Students WHERE city = 'Nashik' AND age > 21;

SELECT * FROM Students WHERE city = 'Mumbai' OR age < 21;
