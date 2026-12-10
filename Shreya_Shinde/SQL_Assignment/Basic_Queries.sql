-- PART 2: SQL CONDITIONS AND OPERATORS

-- 11. Find students whose age is between 20 and 25
SELECT * FROM Students WHERE AGE BETWEEN 20 AND 25;

-- 12. Find students who belong to Nashik or Pune.
SELECT * FROM Students WHERE city IN ('Nashik', 'Pune');

-- 13. Find students whose names start with 'S'.
SELECT * FROM Students WHERE student_name LIKE 'S%';

-- 14. Find students whose names end with 'a'.
SELECT * FROM Students WHERE student_name LIKE '%a';

-- 15. Find students whose email contains 'gmail'
SELECT * FROM Students WHERE email LIKE '%gmail%';

-- 16. Display students whose age is not equal to 22.
SELECT * FROM Students WHERE age != 22;

-- 17. Find students using the IN operator.
SELECT * FROM Students WHERE city IN ('Mumbai', 'Delhi', 'Pune');

-- 18. Find students using the NOT IN operator.
SELECT * FROM Students WHERE city NOT IN ('Mumbai', 'Delhi', 'Pune');

-- 19. Display records using the AND operator.
SELECT * FROM Students WHERE age > 20 AND city = 'Nashik';

-- 20. Display records using the OR operator.
SELECT * FROM Students WHERE age < 20 OR city = 'Nashik';