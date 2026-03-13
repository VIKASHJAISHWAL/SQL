DROP TABLE IF EXISTS Student_2023;
DROP TABLE IF EXISTS Student_2024;
CREATE TABLE products(
product_id SERIAL PRIMARY KEY,
product_name VARCHAR(100),
categary VARCHAR(50),
price NUMERIC(10,2),
quantity INT,
added_date DATE,
discount_rate NUMERIC(5,2)
);

INSERT INTO products(product_name, categary, price, quantity, added_date, discount_rate)
VALUES('Laptop','HP com',50000.00,25,'2024-02-03',10.00),
('Charger','HP com ',6000.00,40,'2024-02-04',25.00),
('Datacable','APPLE',4000.00,300,'2025-04-06',100.00),
('Mouse','Dell',7500.00,125,'2026-05-09',30.00),
('Mobile','MOTO',15000.00,140,'2029-02-23',15.00);
 -- drop table if exists products;
SELECT SUM(quantity) AS total_quantity
FROM products
WHERE categary='HP' AND price>2000;

--total number of products
SELECT COUNT(*) AS total_products
FROM products;
--average price of product
SELECT AVG(price) AS Average_price
FROM products;




 
 SELECT * FROM products;