-- Create Employee Table
CREATE TABLE employees2(
     employe_id INT PRIMARY KEY,
	 first_name VARCHAR(50) NOT NULL,
	 last_name VARCHAR(50) NOT NULL,
	 department VARCHAR(50),
	 salary DECIMAL(10,2),
	 joining_date DATE ,
	 age INT
);
SELECT*FROM employees2;
copy 
employees2(employe_id, first_name, last_name, department, salary, joining_date, age
)
FROM 'C:/Users/vikash/Desktop/14/SQL/employee_data.csv'
DELIMITER ','
CSV HEADER;









