SELECT * FROM employee;

INSERT INTO employee(name,position,department,hire_date,salary)
    VALUES('vikash','data_analyst','cse','2026-02-16',60000.00),
        ('suraj','soft_eng','AIML','2026-02-17',55000.00),
	('priyanshu','data scientist','IT','2026-02-18',46000.00),
	('Rahul','AI','AI','2026-02-22',65000.00),
	('pratham','java devloper','cse','2026-02-23',80000.00);

TRUNCATE TABLE employee;

TRUNCATE TABLE employee RESTART IDENTITY;
	