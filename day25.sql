SELECT*FROM products;

-- 1. Assignment Question
SELECT product_name,quantity,
            CASE
			    WHEN quantity>=10 THEN 'InStock'
			    WHEN quantity BETWEEN 5 AND 9 THEN 'Limited Stock'
			    ELSE 'Out of Stock'
			 END AS Stock_Status
FROM products;   
--2.Assignment Question
SELECT product_name,categary,
CASE
    WHEN categary LIKE 'Electronics%' THEN 'Electronics Item'
	 WHEN categary LIKE 'Electronics%' THEN 'Electronics Item'
	 ELSE 'Accessory Item'
END AS catagory_status
FROM products;
