# 📚 Online Bookstore SQL Data Analysis

![Online Bookstore SQL Project Banner](./banner.png)

## 📌 Project Overview
This project explores an **Online Bookstore Database** (`onlinebookstore_db`) using SQL to extract actionable business insights. The queries cover inventory tracking, customer purchasing behavior, genre popularity, and overall revenue analysis.

---

## 🗂️ Database Schema
The database consists of three core relational tables:
* **`Books`**: Stores book details including `Book_ID`, `Title`, `Author`, `Genre`, `Published_Year`, `Price`, and `Stock`.
* **`Customers`**: Contains customer information including `Customer_ID`, `Name`, `City`, and `Country`.
* **`Orders`**: Tracks sales transactions with `Order_ID`, `Customer_ID`, `Book_ID`, `Order_Date`, `Quantity`, and `Total_Amount`.

---

## 🔍 Key Business Questions Solved
The SQL script (`solution_of_online_book_store_axKs1D.sql`) answers 20 analytical questions ranging from basic filtering to multi-table joins and aggregations:

### 📊 Basic & Intermediate Queries
1. **Genre Filtering**: Retrieve all books in the *"Fiction"* genre.
2. **Publication Timeline**: Find books published after the year `1950`.
3. **Regional Customers**: List all customers located in *Canada*.
4. **Date-Range Filtering**: Show all orders placed in *November 2023*.
5. **Inventory Valuation**: Calculate the total stock of books currently available.
6. **Premium Catalog**: Identify the most expensive book in the store.
7. **Bulk Buyers**: Show customers who ordered more than 1 quantity of a book.
8. **High-Value Orders**: Retrieve orders where the total amount exceeds `$20`.
9. **Catalog Diversity**: List all distinct genres available.
10. **Low Stock Alert**: Find the book with the lowest stock available.
11. **Total Revenue**: Calculate the gross revenue across all orders.

### 🚀 Advanced Aggregations & Joins
12. **Sales by Genre**: Retrieve the total number of books sold per genre using `JOIN` and `GROUP BY`.
13. **Pricing Analysis**: Calculate the average price of books. *(Note: Filter `WHERE genre = 'Fantasy'` for Fantasy-specific pricing).*
14. **Repeat Customers**: List customers who have placed at least `2` orders using `HAVING`.
15. **Bestseller Identification**: Find the most frequently ordered book.
16. **Top Fantasy Picks**: Show the top 3 most expensive books in the *"Fantasy"* genre.
17. **Author Performance**: Retrieve total book quantities sold by each author.
18. **High-Spending Cities**: List cities of customers who spent over `$30`.
19. **Top VIP Customer**: Identify the single customer who spent the most overall.
20. **Real-Time Stock Reconciliation**: Calculate remaining stock after fulfilling all orders using `LEFT JOIN` and `COALESCE`.

---

## 🛠️ Tools & Concepts Used
* **Database**: MySQL / Relational SQL
* **SQL Concepts**: `SELECT`, `WHERE`, `BETWEEN`, `ORDER BY`, `LIMIT`, `SUM()`, `AVG()`, `COUNT()`, `JOIN`, `LEFT JOIN`, `GROUP BY`, `HAVING`, `COALESCE()`

---

## 🚀 How to Run
1. Clone this repository:
   ```bash
   git clone https://github.com
   ```
2. Open your SQL client (e.g., MySQL Workbench, DBeaver).
3. Create and populate your `Books`, `Customers`, and `Orders` tables.
4. Execute `solution_of_online_book_store_axKs1D.sql` to run all 20 queries.
