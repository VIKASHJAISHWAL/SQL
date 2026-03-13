--6.Date_Part()-Get specific Date part
--Extract the day of the week from added date
SELECT product_name,added_date,
  DATE_PART('dow',added_date) AS day_of_week
  FROM products;

  SELECT product_name,added_date,
  DATE_PART('YEAR',added_date) AS Year_of_week
  FROM products;

  SELECT product_name,added_date,
  DATE_PART('DAY',added_date) AS Day_of_week
  FROM products;

--7.DATE_TRUNC() Truncate Date to Precision Truncate Added date to the start of the month
SELECT product_name,added_date,
DATE_TRUNC('month',added_date) AS month_start
FROM products;


SELECT product_name,added_date,
DATE_TRUNC('week',added_date) AS week_start,
 DATE_PART('DAY',added_date) AS Day_of_week
FROM products;


--8.INTERVAL- Add or Subtract Time intervals
--Add 6 Month Added date 
SELECT product_name,added_date,
 added_date+INTERVAL '3 month'  AS new_date
 FROM products;

--9.Current_Time()-Get Current time
--Reterive only the current time
SELECT CURRENT_TIME AS Current_time;

--10.TO_DATE()-- Convert string to date
--Convert a string to a date formate

SELECT TO_DATE('28-11-2024','DD-MM-YYYY')
AS converted_date;















 