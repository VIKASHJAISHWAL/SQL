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
VALUES('vikash',20,'vikash@gmail.com',lu)

--to rename the username column to full_name
ALTER TABLE users
RENAME COLUMN user_name TO full_name;
SELECT * FROM users ORDER BY user_id ASC;

--to change the age column data type from int to smallint
ALTER TABLE users
ALTER COLUMN age TYPE smallint;

-- to add NOT NULL CONSTRAIN yo city column
ALTER TABLE users
ALTER COLUMN city SET NOT NULL;

--TO ADD CONSTRAINT to age column 
ALTER TABLE users
ADD CONSTRAINT age CHECK(age>=18);


INSERT INTO users(full_name,age,email,city)
VALUES('vinode',20,'vinode@gmail.com','licknow');
