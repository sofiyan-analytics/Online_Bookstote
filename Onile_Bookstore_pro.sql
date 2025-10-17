create database online_bookstore;
--This database is used to manage all data for an online book store, including books, customers, and orders.

CREATE TABLE books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(200),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price DECIMAL(10,2),
    Stock INT
);
--This table stores information about all books, including their title, author, genre, year, price, and available stock.
copy books(Book_ID,	Title,	Author,	Genre,	Published_Year,	Price,	Stock)
from 'P:\SQL\All Excel Practice Files\Books.csv'
delimiter','
csv header;
--Import csv File


CREATE TABLE customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(150),
    Phone VARCHAR(20),
    City VARCHAR(100),
    Country VARCHAR(100)
);
--This table stores customer details such as their name, contact info, city, and country.
copy customers(Customer_ID,	Name,	Email,	Phone,	City,	Country)
from 'P:\SQL\All Excel Practice Files\Customers.csv'
delimiter','
csv header;


CREATE TABLE orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT,
    Book_ID INT,
    Order_Date DATE,
    Quantity INT,
    Total_Amount DECIMAL(10,2),
    FOREIGN KEY (Customer_ID) REFERENCES customers(Customer_ID),
    FOREIGN KEY (Book_ID) REFERENCES books(Book_ID)
);
--his table stores order details, linking each order to a customer and a book, along with date, quantity, and total amount.

copy orders(Order_ID,	Customer_ID,	Book_ID,	Order_Date,	Quantity,	Total_Amount)
from 'P:\SQL\All Excel Practice Files\Orders.csv'
delimiter','
csv header;

select*from books;
select*from customers;
select*from orders;
--show all tables




--1.Retrieve all books in the "Fiction" genre
select*from books where genre='Fiction';

--2.Find books published after the year 1950
select*from books where published_year>1950;

--3.List all customers from the Canada
select*from customers where city='Smithbury';

-4.Show orders placed in November 2023
select*from orders where order_date='2023-11-10';

--5.Retrieve the total stock of books available
select sum(stock) from books where genre='Biography'

--6.Find the details of the most expensive book
select book_id,title,price from books where price= (select max(price) from books)

--7.Show all customers who ordered more than 1 quantity of a book
select   name,quantity from customers join orders
on customers.customer_id=orders.customer_id where quantity>1;

--8.Retrieve all orders where the total amount exceeds $20
select name,title ,quantity,price,(quantity*price) as total_amount from orders
join customers on orders.customer_id=customers.customer_id
join books on books.book_id=orders.book_id where total_amount>240

--9.List all genres available in the Books table
select distinct genre from books;

--10.Find the book with the lowest stock
select min(stock) from books;
select title,stock from books where stock=(select min(stock) from books)

--11.Calculate the total revenue generated from all orders
with total_Amt as(select   price,quantity,(quantity*price) as total from books
join orders on books.book_id=orders.book_id
)
select sum(total) from total_Amt;

SELECT SUM(orders.quantity * books.price) AS revenue
FROM orders
JOIN books ON orders.book_id = books.book_id;

--12.Retrieve the total number of books sold for each genre
create view Total_gen as(select genre,quantity from books
join orders on books.book_id=orders.book_id)
select genre,sum(quantity) as Total_sold from Total_gen group by genre  ;

--13.Find the average price of books in the "Fantasy" genre
select genre,avg(price) from books group by genre having genre='Fantasy';

--14.List customers who have placed at least 2 orders
select name,quantity from customers join orders
on customers.customer_id=orders.order_id where quantity>=2;
--15.Find the most frequently ordered book
create view Total_gen1 as(select title,quantity from books
join orders on books.book_id=orders.book_id)
select title,sum(quantity) as Most_sold from Total_gen1 group by title order by Most_sold desc limit 2 ;

--16.Show the top 3 most expensive books of 'Fantasy' Genre
select title,price from books where price=(select max(price) from books)
--17.Retrieve the total quantity of books sold by each author
select author, sum(quantity) from books  join orders
on books.book_id=orders.book_id group by author
--18.List the cities where customers who spent over $30 are located
select  city,max(quantity*price) as Total from customers
join orders on customers.customer_id=orders.customer_id join
books on books.book_id=orders.book_id group by city order by total desc limit 1
--19Find the customer who spent the most on orders
select name, sum(quantity) as Totl from customers join orders on
customers.customer_id=orders.customer_id group by name order by Totl desc  limit 1
--20.Calculate the stock remaining after fulfilling all orders
select title,stock,quantity,(stock-quantity) as Remaining from books
join orders on books.book_id=orders.book_id

select*from books;
select*from customers;
select* from orders  ;