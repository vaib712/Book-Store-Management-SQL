--------------------------------------------------------------------------------------------------------------------------------------------
														-- Creating Tables --
--------------------------------------------------------------------------------------------------------------------------------------------
-- drop table if exists books ;
Create table books
(
		Book_ID int primary key,
		Title Varchar(100),
		Author varchar(50),
		Genre varchar(50),
		Published_year int,
		Price numeric(10,2),
		Stock int
);

-- drop table if exists our_Customers ;
Create table our_Customers
(
		Customer_ID	int primary key,
		Customer_Name varchar(100),
		Email varchar(100),
		Phone varchar(15),
		City varchar(100),
		Country	varchar(100)
);

-- drop table if exists orders ;
Create table orders
(
		Order_ID int primary key,
		Book_ID int	references books(Book_ID) ,
		Customer_ID int references our_Customers(Customer_ID),
		Order_Date date,
		Quantity int,
		Total_Amount numeric(10,2)
);
--------------------------------------------------------------------------------------------------------------------------------------------
												-- Import data into tables --
--------------------------------------------------------------------------------------------------------------------------------------------
copy books(Book_ID,	Title, Author, Genre, Published_Year, Price, Stock)
from 'C:\Learning Projects\Learning DA\SQL Learning Files\SQL Raw Data\ST - SQL ALL PRACTICE FILES\All Excel Practice Files\Books.csv'
csv header;

copy our_Customers(Customer_ID, Customer_Name, Email, Phone, City, Country)
from 'C:\Learning Projects\Learning DA\SQL Learning Files\SQL Raw Data\ST - SQL ALL PRACTICE FILES\All Excel Practice Files\Customers.csv'
csv header;

copy orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount)
from 'C:\Learning Projects\Learning DA\SQL Learning Files\SQL Raw Data\ST - SQL ALL PRACTICE FILES\All Excel Practice Files\Orders.csv'
csv header;

select * from books;
select * from our_Customers;
select * from orders;
--------------------------------------------------------------------------------------------------------------------------------------------
													-- BASIC QUESTIONS --
--------------------------------------------------------------------------------------------------------------------------------------------
-- 1) Retrive all books in the "Fiction" Genre:
Select * from books
where genre like 'Fantasy';

-- 2) Find Books published after the year 1950:
Select * from books
where published_year > 1980;

-- 3) List all Customers from Canada:
select * from our_Customers
where country = 'Canada';

-- 4) Show orders placed in nov 2023:
select * from orders
where extract (year from order_date )= 2023;

-- 5) Retrive the total stocks of books available:
select sum(stock) as total_stocks from books;

-- 6) Find the details of the most expensive book:
select * from books
order by price desc
limit 1; -- offset 1;

select * from books
select max(price) from books;

-- 7) Show all customers who ordered more than 0ne book:
select * from orders
where quantity>1;

-- 8) Retrive all orders where the total amount exceeds $20:
select * from orders
where total_amount>20;

-- 9) List all genres available in the books table:
select distinct(genre) from books;

-- 10) Find the book with the lowest stock:
select * from books 
order by stock 
limit 1;
-- 11) Calculate total revenue from all orders:
select sum(total_amount) as revenue
from orders;
----------------------------------------------------------------------------------------------------------------------------------------------
															  -- END --
----------------------------------------------------------------------------------------------------------------------------------------------
select * from books;
select * from our_Customers;
select * from orders;
--------------------------------------------------------------------------------------------------------------------------------------------
														-- ADVANCE QUESTIONS --
--------------------------------------------------------------------------------------------------------------------------------------------
-- 1) Retrive the total number of books sold by each genre:
select * from orders;
select b.genre , sum(o.quantity) as total_quantity
from orders o
join books b on o.book_id = b.book_id
group by genre;

-- 2) Find the average price of books in the "Fantasy " genre: 
select avg(price) as avg_price from books
where genre = 'Fantasy';

-- 3) List customers who have placed at least 2 orders:
select o.customer_id,c.customer_name, count(o.order_id) as order_count
from orders o
join our_customers c on c.customer_id = o.customer_id
group by o.customer_id ,c.customer_name
having count(order_id) >=2;

-- 4) Find the most frequently ordered book:
select o.book_id, b.title, count(o.order_id) as total_orders
from orders o
join books b on o.book_id=b.book_id
group by o.book_id , b.title
order by total_orders desc
limit 1;

-- 5) Show the top 3 most expensive books of 'Fantasy' genre:
select * from books
where genre='Fantasy'
order by price desc
limit 3;

-- 6) Retrieve the total quantity of books sold by each author:
select o.book_id, b.author, sum(o.quantity) as total_quantity
from orders o
join books b on b.book_id=o.book_id
group by o.book_id , b.author;

-- 7) List the cities where customers who spent over $30 are located:
select distinct c.city , total_amount
from orders o
join our_customers c on o.customer_id=c.customer_id		-- #IMP
where o.total_amount >30;

-- 8) Find the customer who spent the most on orders
select o.customer_id, c.customer_name, sum(total_amount) as max_expenditure
from orders o
join our_customers c on c.customer_id=o.customer_id
group by o.customer_id ,c.customer_name
order by max_expenditure desc
limit 50;

-- 9) Finding top 10% in terms of expenditure
SELECT SUM(revenue) AS total_top_50_revenue
FROM (
    SELECT
        customer_id,
        SUM(total_amount) AS revenue
    FROM orders
    GROUP BY customer_id
    ORDER BY revenue DESC
    LIMIT 50
);

