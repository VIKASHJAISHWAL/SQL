-- Create Employee Table
CREATE TABLE employees(
     employe_id SERIAL PRIMARY KEY,
	 first_name VARCHAR(50) NOT NULL,
	 last_name VARCHAR(50) NOT NULL,
	 department VARCHAR(50),
	 salary DECIMAL(10,2) CHECK (salary>0),
	 joining_date DATE NOT NULL,
	 age INT CHECK(age>=18)
);

--Table create h gaya hai to data iske andar insert karenge
INSERT INTO employees(first_name,last_name,department,salary,joining_date,age)
VALUES('vikash','jaishwal','CSE',65000.00,'2022-02-03',20),
('suraj','gupta','civil',55000.00,'2022-04-05',21),
('shariq','mohmadd','IT',65000.00,'2022-05-07',23),
('pratham','awasti','AI',63000.00,'2022-06-04',25),
('sonu','khuswaha','IT',70000.00,'2024-05-06',26);

--Data table ke anadar insert ho gaya hai ab ham isko show karenge
SELECT*FROM employees;
--ASSIGNMENT
--1.Q:Retrive all employees 'First name their department'
SELECT first_name,department FROM employees;

--2.Q:Update the salary of all employees in the 'IT' departmentby increasing it by 10%
UPDATE employees
SET salary=salary+(salary*0.1)
WHERE department='IT';

--3.Q:Delete all employees who are older than 34 year
DELETE FROM  employees
WHERE age>=34;

--4.Q: Add a new column email to the employees table
ALTER TABLE employees
ADD COLUMN email VARCHAR(100);


--5.Q:Rename the department column to dept_name
ALTER TABLE employees
RENAME COLUMN department TO dept_name;

--6.Q:Retrive the name of employees who joined after january 1, 2021.
SELECT first_name,last_name FROM employees
WHERE joining_date>'2022-01-10';

--7.Q:Change the data type of the salary column to integer
ALTER TABLE employees
ALTER COLUMN salary TYPE INTEGER USING salary::INTEGER;

--8.Q:list all employees with their age and salary in decreasing order of salary
SELECT first_name,age,salary FROM employees
ORDER BY salary DESC;

--9.Q:Insert a new employee with the following details
--('Raj','Singh',60000,'2023-09-15',30)
ALTER INTO employees(first_name,last_name,department,salary,joining_date,age)
VALUES('Raj','Singh','Marketing',60000,'2023-09-15',30);

--10.Q:Update age of employee +1 to every employee
UPDATE employees
SET age = age+1


















