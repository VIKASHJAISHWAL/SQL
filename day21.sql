SELECT*FROM products;
--get all the categary in UPPER CASE
SELECT UPPER (categary) AS Category_Capital
FROM products;
--GET all the categary in LOWER CASE
SELECT LOWER(categary) AS Category_Lower
FROM products;
--join product_name and category_text with hypen
SELECT CONCAT(product_name,'-',categary)
AS product_details
FROM products;
--Extract the first 3 character from product name
SELECT SUBSTRING(product_name,1,10) AS short_name
FROM products;
--Count length
SELECT product_name ,LENGTH(product_name) AS Count_of_char
FROM products;
--Remove and leading and trailing space from string
SELECT TRIM('   Laptop    ') AS Trimmed_Text;

--Replace the word 'Phone' with 'Device' in product_name
SELECT REPLACE(product_name,'phone','device') AS updated
FROM products;

--Get the firt 3 character from categary
SELECT LEFT
(categary,3) AS categary_capital
FROM products;

--Get the last 3 character from categary
SELECT RIGHT
(categary,3) AS categary_capital
FROM products;




























