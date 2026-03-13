SELECT*FROM products;

--1.Now()--GET current date and time
SELECT NOW() AS CURRENT_DATETIME;

--2.Current_date()-get current date
SELECT CURRENT_DATE AS TODAYDATE;
--3.Extract parts of date extract the year , month, and day from the added date column.
SELECT product_name,
   EXTRACT(YEAR FROM added_date) AS Year_Added
   FROM products;
----------------------------------------------------------------------------------------------
SELECT product_name,
   EXTRACT(YEAR FROM added_date) AS Year_Added,
    EXTRACT(MONTH FROM added_date) AS Month_Added,
	 EXTRACT(DAY FROM added_date) AS Day_Added
   FROM products;



--5.TO-CHAR()--Formate dates as string Formate added_date in a custom formate (DD-MON-YYYY)
SELECT product_name,
    TO_CHAR(added_date,'DD-MON-YYYY') AS Age_science_added
     FROM products;
	

   
