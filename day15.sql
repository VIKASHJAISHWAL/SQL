SELECT * FROM employee4;
--USING Equal to OPerator
SELECT*FROM employee4
WHERE age=30;

-- Matches all except 30
SELECT * FROM employee4
WHERE age<>30;
--Salary greater than 50000
SELECT first_name,last_name,salary FROM employee4
WHERE salary>50000;