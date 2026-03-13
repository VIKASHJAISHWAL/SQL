SELECT*FROM products;
/*1.CASE FUNCTION- categorizing Based on comdition
Expensive if the price is greater than or equal to 50000
Moderate if the price is between 10000 and 49999
Affordable if the price is less than 10000
*/

SELECT product_name,price,
                 CASE 
				 WHEN price>=50000 THEN 'Expensive'
				 WHEN price>=10000 AND price<=49999
				 THEN 'Moderate'
				 ELSE 'Affordable'
				 END AS price_category
FROM products;				 
				 
				 
