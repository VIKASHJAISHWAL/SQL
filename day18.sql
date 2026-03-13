SELECT * FROM employee4;

--Find employees where the email column is NULL (if applicable)
SELECT first_name,last_name,email FROM employee4
WHERE email is NULL;

--LIST employee sorted by salary in descending order 

SELECT first_name,last_name,salary
FROM employee4
ORDER BY salary DESC;

--Retrive the top 5 highest -paid employees
SELECT first_name,last_name,salary
FROM employee4
ORDER BY salary  DESC
LIMIT 5;
--Retrive a list of unique departments
SELECT DISTINCT department
FROM employee4;


SELECT  COUNT (DISTINCT department)
FROM employee4;


SELECT  COUNT (DISTINCT department) AS DEP_UNIQUE_COUNT
FROM employee4;



