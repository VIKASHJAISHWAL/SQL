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
   departments d
ON e.department_id=d.department_id;   
--CROSS JOIN
SELECT 
     e.first_name,
	 e.last_name,
	 d.department_name
FROM
     Employees3 e
CROSS JOIN
     Departments d;

--SELF JOIN
SELECT 
     e1.first_name AS employee1,
	 e2.first_name AS employee2,
	 d.department_name
FROM 
     Employees3 e1
JOIN 
     Employees3 e2

ON 
   e1.department_id=e2.department_id
   AND
   e1.employee_id!=e2.employee_id
   JOIN
      Departments d
   ON e1.department_id=e2.department_id;	  
	 
	 
	 
	
	 


