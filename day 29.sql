--FULL OUTER JOIN
SELECT*FROM Departments;
SELECT *FROM Employees3;
SELECT 
   e.employee_id,
   e.first_name,
   e.last_name,
   d.department_name
FROM
    Employees3 e
	FULL OUTER JOIN
	Departments d
	ON e.department_id=d.department_id;

-- CROSS JOIN 
SELECT 
     e.first_name,
	 e.last_name,
	 d.department_name
FROM 
    Employees3 e
CROSS JOIN
    Departments d;
	 
	 




	
