SELECT * FROM products;

SELECT product_name,categary,price,
       ROW_NUMBER() OVER (PARTITION BY categary ORDER BY price DESC)AS row_num
FROM products;	   


SELECT product_name,categary,price,
       DENSE_RANK() OVER (PARTITION BY categary ORDER BY price DESC)AS row_num
FROM products;	   



SELECT product_name,categary,price,
       SUM(price) OVER (PARTITION BY categary ORDER BY price ASC)AS running_total
FROM products;		   


SELECT product_name,categary,price,
       AVG(price) OVER (PARTITION BY categary ORDER BY price ASC)AS running_total
FROM products;
