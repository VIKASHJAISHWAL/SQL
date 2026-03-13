--Create database 
CREATE DATABASE OnlineBookstore;
--Switch to the data base
--\c OnlineBookstore;
--Create table 
DROP TABLE IF EXISTS Books;
CREATE TABLE Books(
   Book_ID SERIAL PRIMARY KEY,
   Title VARCHAR(100),
   Author VARCHAR(100),
   Genre VARCHAR(50),
   Published_Year INT,
   Price NUMERIC(10,2),
   Stock INT
);

DROP TABLE IF EXISTS Customer;

CREATE TABLE Customers(
Customer_ID SERIAL PRIMARY KEY,
Name VARCHAR(100),
Email VARCHAR(100),
Phone VARCHAR(15),
City VARCHAR(50),
Country VARCHAR(150)
);

DROP TABLE IF EXISTS Orders;

CREATE TABLE Orders(
Order_ID SERIAL PRIMARY KEY,
Customer_ID INT REFERENCES Customers(Customer_ID),
Book_ID INT REFERENCES Books(BooK_ID),
Order_Date DATE,
Quantity INT,
Total_Amount NUMERIC(10,2)
);

SELECT*FROM Books;
SELECT*FROM Customers;
SELECT*FROM Orders;

--Imort the data into books table



COPY Books(Book_ID,Title,Author,Genre,Published_Year,Price,Stock)
FROM 'E:\Books.csv'
DELIMITER ','
CSV HEADER;

COPY Customers(Customer_ID,Name,Email,Phone,City,Country)
FROM 'E:\Customers.csv'
DELIMITER ','
CSV HEADER;


COPY Orders(Order_ID,Customer_ID,Book_ID,Order_Date,Quantity,Total_Amount)
FROM 'E:\Orders.csv'
DELIMITER ','
CSV HEADER;

--1)Retrive all books in the "Fiction" Genre;
SELECT * FROM Books
WHERE Genre='Fiction';

--2)Find Books Published after the year 1950;
SELECT*FROM Books
WHERE Published_Year>1950;

--3)List all customer from canada
SELECT*FROM Customers
WHERE country='Canada';

--4)Show order placed in november 2023;
SELECT * FROM Orders
WHERE Order_Date BETWEEN '2023-11-01' AND '2023-11-30';

--5)Retrive the total stock of books available
SELECT SUM(Stock) AS Total_Stock
FROM Books;
--6)Find details of the most expensive book;
SELECT*FROM Books ORDER BY Price;--ye price ko assending order me kar dega
SELECT*FROM Books ORDER BY Price DESC;--ye decending order me kar dega
SELECT*FROM Books ORDER BY Price DESC LIMIT 1;--Jiska sabse jayada cost hai.

--7)Show all the customers who orderd more than 1 quantity of a book.
SELECT*FROM Orders
WHERE quantity>1;

--8)Retrive all orders where total ammount excecds $20;
SELECT*FROM Orders
WHERE Total_Amount>20;

--9)List all genre available in the books Table
SELECT DISTINCT genre FROM Books;

--10)Find the book with the lowest stock;
SELECT*FROM Books ORDER BY Stock limit 1;

--11)Calculate the total revenue generated from all orders.
SELECT SUM(Total_Amount) AS revenue FROM orders;

--Advanced Queryies
--1)Retrive the Total number of books sold for each genre

SELECT*FROM ORDERS;
SELECT b.Genre ,SUM(O.Quantity) AS Total_Books_Sold
FROM Orders o
JOIN Books b ON O.book_id=b.book_id
GROUP BY B.Genre;

--2)Find the average price of books in the "Fantasy" genre;

SELECT AVG(Price) AS Average_Price
FROM Books
WHERE Genre='Fantasy'

--3)List Customers who have placed at least 2 orders;
SELECT O.Customer_id,c.name,COUNT(o.Order_id) AS ORDER_COUNT
FROM Orders o
JOIN Customers c ON O.Customer_id=c.Customer_id
GROUP BY O.Customer_id,c.name
HAVING COUNT(order_id)>=2;

--4)Find the most frequently ordered book;
SELECT O.Book_id,b.title,COUNT(O.order_id) AS ORDER_COUNT
FROM Orders o
JOIN Books b ON O.book_id=b.book_id
GROUP BY O.book_id,b.title
ORDER BY ORDER_COUNT DESC LIMIT 1;

--5)Show the top 3 expensive books of 'Fantsy' Genre
SELECT*FROM books
WHERE genre='Fantasy'
ORDER BY price DESC LIMIT 3;

--6)Retrive the total Quantity of books sold  by each author
SELECT b.author,SUM(o.quantity) AS Total_Books_sold
FROM orders o
JOIN books b ON O.book_id=b.book_id
Group BY b.author;

--7)List the cities where customers who spent over $30 are located;
SELECT DISTINCT c.city,total_amount
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id

WHERE o.total_amount>30;

--8)Find the customer Who spent the most on orders;
SELECT c.customer_id,c.name,SUM(O.total_amount) AS Total_spent
FROM Orders o
JOIN Customers c ON o.customer_id=c.customer_id
GROUP BY c.customer_id,c.name
ORDER BY Total_spent DESC LIMIT 1;

--9)Calculate the stock remaining after fulfilling all oderers;
SELECT b.book_id,b.title,b.stock,
COALESCE(SUM(o.quantity),0) AS Order_quantity,
b.stock=COALESCE(SUM(o.quantity),0) AS Remaining_Quantity
FROM books b
LEFT JOIN orders o ON b.book_id=o.book_id
GROUP BY b.book_id;
















