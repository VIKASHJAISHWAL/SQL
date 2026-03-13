--create employees3 table 
DROP  TABLE Employees3;

CREATE TABLE Employees3(
   employee_id SERIAL PRIMARY KEY,
   first_name VARCHAR(50),
   last_name VARCHAR(50),
   department_id INT
);

--Instert data into employee
INSERT INTO Employees3(first_name,last_name,department_id)
VALUES
  ('Rahul','Sharma',101),
  ('Priya','Mehta',102),
  ('Ankit','Verma',103),
  ('Simran','Kaur',NULL),
  ('Aman','Singh',101);

SELECT*FROM employees3;

--Create department table
CREATE TABLE Departments(
   department_id INT PRIMARY KEY,
   department_name VARCHAR(50)
);

--Insert data into department
INSERT INTO Departments(department_id,department_name)
 VALUES
  (101,'Sales'),
  (102,'Marketing'),
  (103,'IT'),
  (104,'HR');

SELECT *FROM Departments; 

--INNER JOIN
SELECT 
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_id,
    d.department_name
FROM Employees3 e
INNER JOIN Departments d
ON e.department_id = d.department_id;

--LEFT JOIN
SELECT 
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_id,
    d.department_name
FROM Employees3 e
LEFT JOIN Departments d
ON e.department_id = d.department_id;

--RIGHT OUTER JOIN
SELECT 
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_id,
    d.department_name
FROM Employees3 e
RIGHT JOIN Departments d
ON e.department_id = d.department_id;



























