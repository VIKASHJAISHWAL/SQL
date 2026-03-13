SELECT * FROM employee4;

--Retrive employees whose salary is between 40000 and 60000-USE BETWEEN OPERATOR
SELECT first_name,last_name, salary FROM employee4
WHERE salary BETWEEN 40000 AND 60000;

--Find employees WHOSE email address end with gmail.com --USE LIKE operator
SELECT first_name,last_name,email
FROM employee4
WHERE email LIKE '%gmail.com';
--Retrive employee who beleong to either the 'finance' or 'Marketing' department --USE IN operator
SELECT first_name,last_name,department FROM employee4
WHERE department IN ('Finance','Marketing');