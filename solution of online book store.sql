create database onlinebookstore_db;
use onlinebookstore_db;
show tables;
select * from books;
#------1. Retrieve all books in the “Fiction” genre.
select * from books where genre = 'fiction';
#------2. Find books published after the year 1950.
select * from books where published_year > 1950;
#------3. List all customers from Canada.
select * from customers where country = 'canada';
#-----4. Show orders placed in November 2023.
select * from orders;
select * from orders where order_date >= '2023-11-01' and order_date <'2023-12-01';
select * from orders where order_date between '2023-11-01' and '2023-11-30';
#----5. Retrieve the total stock of books available.
select sum(stock) total_stock from books;
#-----6. Find the details of the most expensive book.
select * from books order by price desc limit 1;
#-----7. Show all customers who ordered more than 1 quantity of a book.
select * from customers;
select * from orders;
select customers.Name, orders.quantity as order_more_1 from customers join orders on customers.customer_id = orders.customer_id where orders.quantity > 1;
#------8. Retrieve all orders where the total amount exceeds $20.
select * from orders where total_amount > 20;
#------9. List all distinct genres in the bookstore.
select distinct genre from books;
#-----10. Find the book with the lowest stock available.
select * from books order by stock asc limit 1;
#-------11. Calculate the total revenue from all orders.
select sum(total_amount) total_revenue from orders;
#------12. Retrieve the total number of books sold for each genre.
select b. genre, sum(o.quantity) total_sold from books b join orders o on b.book_id = o.book_id group by b.genre;
#-----13. Find the average price of books in the “Fantasy” genre.
select avg(price) avg_price from books;
#---------14. List customers who have placed at least 2 orders.
select customer_id, count(order_id) order_count from orders group by customer_id having count(order_id) >= 2;
#------15. Find the most frequently ordered book.
select book_id, count(order_id) order_count from orders group by book_id order by order_count desc limit 1;
#------16. Show the top 3 most expensive books of the “Fantasy” genre.
select * from books where genre = 'Fantasy' order by price desc limit 3;
#------17. Retrieve the total quantity of books sold by each author.
select b. author, sum(o.quantity) total_sold from books b join orders o on b. book_id = o. book_id group by b. author order by total_sold desc;
#-------18. List the cities of customers who spent over $30
select distinct c.city,c.name,sum(o.Total_Amount) as Total_Spent from customers c
join orders o on c.customer_id = o.customer_id group by c.customer_id,c.city,c.name
having sum(o.Total_Amount)>30;
#------19. Find the customer who spent the most on orders.
SELECT c.Customer_ID, c.Name, SUM(o.Total_Amount) AS Total_Spent
FROM Customers c
JOIN Orders o ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Name
ORDER BY Total_Spent DESC
LIMIT 1;
#------20. Calculate the stock remaining after fulfilling all orders.
SELECT 
    b.Book_ID, 
    b.Title, 
    b.Stock AS Initial_Stock, 
    COALESCE(SUM(o.Quantity), 0) AS Order_Quantity,
    b.Stock - COALESCE(SUM(o.Quantity), 0) AS Remaining_Stock
FROM Books b
LEFT JOIN Orders o ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID, b.Title, b.Stock;





