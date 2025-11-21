CREATE TABLE books (
Book_ID SERIAL PRIMARY KEY,	
Title VARCHAR(100),
Author VARCHAR(100),
Genre VARCHAR(50),
Published_Year INT,
Price NUMERIC(10,2),
Stock INT
);

CREATE TABLE Customers (
Customer_ID SERIAL PRIMARY KEY,
Name VARCHAR(100),
Email VARCHAR(100),
Phone VARCHAR(15),
City VARCHAR(50),	
Country VARCHAR(150)
);

CREATE TABLE Orders (
Order_ID SERIAL PRIMARY KEY,
Customer_ID INT REFERENCES Customers(Customer_ID),
Book_ID INT REFERENCES Books(Book_ID),
Order_Date DATE,
Quantity INT,
Total_Amount NUMERIC(10,2)
);

SELECT * FROM BOOKS;
SELECT * FROM Customers;
SELECT * FROM Orders;


--Import Data into Books Table
COPY books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM 'C:\\Users\\Ishaque\\Downloads\\booki.csv'
CSV HEADER;

--Import Data into Customers
COPY Customers(Customer_ID, Name, Email, Phone, City, Country)
FROM 'C:\Users\Ishaque\Downloads\Customersa.csv'
CSV HEADER;

--Import Data into orders
COPY Orders(Order_ID, Customer_ID, Book_ID, Order_date, Quantity, Total_Amount)
FROM 'C:\Users\Ishaque\Downloads\Orders (1).csv'
CSV HEADER;




---1) Retrieve all books in the "Fiction" genre:
      SELECT * FROM books
	  WHERE Genre ='Fiction';

---2) Find books published after the year 1950:
      SELECT * FROM books
	  WHERE Published_Year > 1950;

---3) List all customers from the Canada:
      SELECT * FROM Customers
	  WHERE country='Canada';

---4) Show orders placed in November 2023:
      SELECT * FROM Orders
	  WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

---5) Retrieve the total stock of books available:
      SELECT 
	  sum(stock) from books;


---6) Find the details of the most expensive book:
      SELECT * FROM books
	  ORDER BY price DESC
	  LIMIT 1;

---7) Show all customers who ordered more than 1 quantity of a book
     SELECT NAME,
	 QUANTITY
	 FROM Customers as c
     INNER JOIN orders as o
     on c.Customer_ID = o.Customer_id
	 WHERE quantity >= 2
	 ORDER BY quantity;


---8) Retrieve all orders where the total amount exceeds $20
     SELECT * FROM orders
	 WHERE Total_amount > 20;

---9) List all genre available in the Books table:
     SELECT DISTINCT(genre) FROM books;
	 
---10)Find the book with the lowest stock:
     SELECT * FROM books
	 ORDER BY stock
	 LIMIT 1;

---11) Calculate the total revenue generated from all the orders:
      SELECT 
	  SUM(Total_amount) AS revenue
	  FROM orders;

---12) Retrieve the total number of books sold for each genre:
       SELECT SUM(quantity) AS total_books,
	   genre
	   FROM books as b
	   FULL JOIN Orders AS o
	   ON b.Book_ID = o.Book_ID
	   GROUP BY GENRE;

---13) Find the average price of books in the "Fanatasy" genre:
       SELECT 
	   AVG(price) AS avg_price
	   FROM books
	   WHERE genre ='Fantasy';

---14)List customers who have placed at least 2 orders:
      SELECT customer_id, COUNT(order_id) AS order_count
	  FROM orders
	  GROUP BY customer_id
	  HAVING COUNT(order_id) >=2;

---15) Find the most frequently ordered book:
       SELECT book_id, COUNT(order_id) AS order_count
	   FROM Orders
	   group by book_id
	   order by order_count DESC
	   LIMIT 1;


---16) Show the top 3 most expensive books of 'Fantasy' Genre:
       SELECT title,
	          price
	  FROM books
	  WHERE genre = 'Fantasy'
	  ORDER BY price DESC
	  LIMIT 3;


---17) Retrieve the total quantity of books sold by each author
       SELECT b.author,
	          SUM(o.quantity) AS total_quantity
		FROM books as b
		FULL JOIN orders as o
		ON b.book_id = o.book_id
		group by b.author;

---18) List the cities where customers who spent over $30 are located:
       SELECT  DISTINCT c.city,
	          o.customer_id,
			  SUM(o.total_amount) as spent_amount
       FROM orders as o
	   FULL JOIN customers as c
	   ON c.customer_id = o.customer_id
	   WHERE o.total_amount > 30
	   GROUP BY c.city, o.customer_id
	   ORDER BY o.customer_id;


---19) Calculate the stock remaining after fulfilling all orders:
       SELECT b.book_id,
	          b.title,
			  b.stock,
			  
			  COALESCE(SUM(o.quantity),0) AS order_quantity,
		      (b.stock -  COALESCE(SUM(o.quantity),0)) AS stock_remaining
	   FROM books as b
	   LEFT JOIN orders as o
	   ON b.book_id = o.book_id
	   GROUP BY b.book_id;



---20) Find the customer who spent the most on orders:
      SELECT c.name,
	         c.customer_id,
	         SUM(o.total_amount) as total_spent
	 FROM orders AS o
	 FULL JOIN customers AS c
	 ON c.customer_id = o.customer_id
	 GROUP BY c.name, c.customer_id
	 ORDER BY total_spent DESC;
    