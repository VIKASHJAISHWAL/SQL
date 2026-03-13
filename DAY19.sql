DROP TABLE IF EXISTS employee4;
-- Create a student data
CREATE TABLE Student_2023(
student_id INT PRIMARY KEY,
student_name VARCHAR(100),
course VARCHAR(50)
);

--insert the data into created table
INSERT INTO Student_2023(student_id,student_name,course)
VALUES(101,'vikash jaishwal','BTECH'),
(102,'Priyanshu singh','BTECH'),
(103,'Rajan kumar','Civil'),
(104,'Suraj Kumar','Mecenical');


CREATE TABLE Student_2024(
student_id INT PRIMARY KEY,
student_name VARCHAR(100),
course VARCHAR(50)
);


INSERT INTO Student_2024(student_id,student_name,course)
VALUES(101,'vikash jaishwal','BTECH'),
(102,'Priyanshu singh','BTECH'),
(103,'Rajendra kumar','Civil'),
(104,'Surendra Kumar','Mecenical');

-- UNION OPERATION
SELECT student_name,course 
FROM Student_2023
UNION
SELECT student_name,course 
FROM Student_2024;


-- UNION ALL OPERATION
SELECT student_name,course 
FROM Student_2023
UNION ALL
SELECT student_name,course 
FROM Student_2024;

-- INTERSECT OPERATION
SELECT student_name,course 
FROM Student_2023
INTERSECT
SELECT student_name,course 
FROM Student_2024;

-- EXCEPT OPERATION
SELECT student_name,course 
FROM Student_2023
EXCEPT
SELECT student_name,course 
FROM Student_2024;























SELECT * FROM Student_2023;
SELECT * FROM Student_2024;