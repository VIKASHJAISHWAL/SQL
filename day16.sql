SELECT*FROM employee4;

-- using AND operator
SELECT salary,age FROM employee4
WHERE age>=40 AND salary>=50000;


SELECT*FROM employee4
WHERE age>=40 AND salary>=50000;

--USing OR operator
SELECT*FROM employee4
WHERE age>=40 OR salary>=50000;

SELECT salary,age FROM employee4
WHERE age>=40 AND salary>=50000;
--USING NOT operator
SELECT*FROM employee4
WHERE not(department='IT');

-- SELECT salary,age FROM employee4
-- WHERE age>=40 AND salary>=50000;













