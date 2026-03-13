SELECT * FROM employee4;
--Retrive the first_name,Salary,and calculate a 10% bonus on the salary

SELECT first_name,salary ,(salary*0.10) AS BONUS
FROM employee4;
--2.Q:Calculate the annuwal salary and salary incremented by 5% show the monthly new salary as well as
SELECT first_name,last_name,salary,(salary*12) AS annuwal_salary,
(salary*0.05) AS increment_ammount,
(salary*1.05) AS new_salary,
salary+(salary*0.05) AS new_salary2
from employee4;