
create database book_store_insights;

create table books
(book_id int primary key ,
title varchar(100),
author varchar(100),
genre varchar(50),
published_year int ,
price numeric(10,2),
stock int
);
select * from books;

create table customers
(customer_id int primary key,
name varchar(100),
email varchar(100),
phone int ,
city varchar(100),
country varchar(100)
);

create table orders 
(order_id int primary key,
customer_id int ,
book_id int ,
order_date date ,
quantity int ,
total_amount numeric (10,2),
 foreign key (customer_id)   references customers(customer_id),
 foreign key (book_id)  references books(book_id)
);

select * from orders;

-- 1)retrieve all books from the fiction genre 
     select * from books 
    where genre='Fiction';

-- 2)find books publsihed after the year 1950
      select *
      from books   
      where published_year >1950;

-- 3) list all customers from canada 
      select * from customers 
      where country='Canada';

-- 4) show orders palced in november 2023
     select * from orders 
     where order_date between '2023-11-01' and '2023-11-30';

-- 5) retreive the total stocks of books available 
     select 
     sum(stock) as total_stock 
     from books ;

-- 6) find the details of the most expensive book
      select * from books 
      order by price desc 
      limit 1;

-- 7) show all customers who ordered more than one quantity of book
      select * from orders
      where quantity >1;

-- 8) retrieve all orders where the total amount exceeds $20
      select * from orders 
      where total_amount > 20;

-- 9) List all genres available in the Books table
      select distinct genre 
      from books;

--10) Find the book with the lowest stock
      select * from books 
      order by stock 
      limit 1;

--11) Calculate the total revenue generated from all orders
      select sum(total_amount) as total_revenue
      from orders ;

-- Advance Questions 

--1) Retrieve the total number of books sold for each genre
     select genre,
     sum(quantity) as total_books_sold 
     from books join
     orders on books.book_id=orders.book_id
     group by genre;

--2) Find the average price of books in the "Fantasy" genre
     select avg(price)
     from books 
     where genre='Fantasy';

--3) List customers who have placed at least 2 orders
     select name ,
     count(*) from orders 
     join customers on
     orders.customer_id=customers.customer_id 
     group by name 
     having count(*)>2 ;

--4) Find the most frequently ordered book
     select title,
     max(quantity) from books join orders 
     on books.book_id = orders.book_id 
     group by title
     limit 1;

--5) Show the top 3 most expensive books of 'Fantasy' Genre
     select * from books 
     where genre ='Fantasy'
     order by price desc 
     limit 3;

--6) Retrieve the total quantity of books sold by each author
	 select author ,
	 sum(quantity) as total_books_sold 
	 from books join orders 
	 on books.book_id=orders.book_id 
	 group by author;

--7) List the cities where customers who spent over $30 are located
     select city
     from customers 
     join orders on customers.customer_id=orders.customer_id 
     where total_amount>30 
     group by city;

--8) Find the customer who spent the most on orders
     select name ,
     sum(total_amount) as most_spent_customer
     from customers join orders on
     customers.customer_id=orders.customer_id
     group by name 
     limit 1;



 
 

