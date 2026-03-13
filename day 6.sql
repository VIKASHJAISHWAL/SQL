--DROP THE TABLE IF IT ALREADY EXIST
DROP TABLE IF EXISTS users;


--CREATE THE USRES TABLE
CREATE TABLE IF NOT EXISTS users(
user_id SERIAL PRIMARY KEY,
user_name VARCHAR(50) NOT NULL,
age INT,
email VARCHAR(50) NOT NULL,
city VARCHAR(50)
);

SELECT * FROM users;
--INSERT 5 SAMPLE USERS INTO THE USERS LABEL
INSERT INTO users(user_name,age,email,city)
VALUES('vikash',20,'vikash@gmail.com','luckonow'),
('suraj',23,'suraj@gmail.com','gorakhpur'),
('vishnu',24,'vishnu@gmail.com','delhi'),
('shariq',26,'shariq@gmail.com','deoria'),
('aditya',28,'aditya@gmail.com','panjab');

SELECT user_id,user_name FROM users;

UPDATE users
SET age=26
WHERE user_name ='vikash';

SELECT * FROM users ORDER BY user_id ASC;
UPDATE users
SET city='Chennai'
WHERE age>=25;

--2 chijo koe ek sath update karna
UPDATE users
SET age=31,city='kolkata'
WHERE user_name='vikash';

