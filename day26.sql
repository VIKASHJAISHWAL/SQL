SELECT * FROM products;

ALTER TABLE products
ADD COLUMN discount_price NUMERIC(10,2);

UPDATE products
SET discount_price = NULL
WHERE product_name in ('Laptop','Desk');

UPDATE products
SET discount_price = price*0.9
WHERE product_name not in ('Laptop','Desk');

SELECT product_name,price,discount_price
FROM products;

SELECT product_name,
COALESCE(discount_price,price) AS final_price
FROM products;

