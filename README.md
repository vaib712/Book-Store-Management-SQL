# Book Store Management — SQL Data Analysis Project

An end-to-end SQL project that models a relational book store database and answers real business questions across inventory, customers, and sales — from basic exploration to advanced revenue and customer-segmentation analysis.

## 🎯 Project Overview

This project simulates the backend database of a book store and uses PostgreSQL to extract actionable business insights. It covers the full analyst workflow: schema design, data ingestion, data exploration, and progressively advanced querying — moving from single-table filters to multi-table joins, aggregations, and revenue-concentration analysis (e.g., a "top spenders" / Pareto-style query).

The goal was to practice writing production-style SQL that a data analyst would use to answer questions stakeholders actually ask — "which genre sells best," "who are our highest-value customers," "which books are running low on stock" — rather than purely academic syntax exercises.

## 🗂️ Dataset

The database consists of three relational tables built from the CSV files in this repo, connected via foreign keys:

Table	Rows	Description
books	500	Book catalog — title, author, genre, publication year, price, stock on hand
our_Customers	500	Customer master data — name, contact info, city, country
orders	500	Transactional order data — book purchased, customer, order date, quantity, total amount

### Schema relationships:

orders.Book_ID → books.Book_ID (foreign key)
orders.Customer_ID → our_Customers.Customer_ID (foreign key)

## Dataset highlights:

📖 7 genres: Fiction, Non-Fiction, Fantasy, Romance, Mystery, Science Fiction, Biography
📅 Books published between 1900 and 2023
🛒 Order history spanning December 2022 – December 2024
🌍 Customers based across 215 countries
🛠️ Tools & Technologies
SQL (PostgreSQL) — schema design, COPY bulk data import, querying
DDL & DML — CREATE TABLE, primary/foreign key constraints, COPY ... CSV HEADER
Core SQL techniques used: JOIN, GROUP BY, HAVING, ORDER BY, aggregate functions (SUM, AVG, COUNT, MAX), subqueries, LIMIT/OFFSET, DISTINCT, date extraction (EXTRACT)

## 📁 Repository Structure
Book-Store-Management-SQL/
│
├── book_store.sql     -- Full SQL script: schema creation, data import, and all analysis queries
├── Books.csv           -- Book catalog data
├── our_Customers.csv    -- Customer master data
├── Orders.csv          -- Order/transaction data
└── README.md           -- Project documentation


## 🔍 Analysis Breakdown
#### Basic Queries (Exploratory)
#### Foundational data exploration to understand the shape of the business:

1. Filtering books by genre and publication year
2. Segmenting customers by country
3. Identifying orders placed within a given time period
4. Calculating total inventory stock and total revenue
5. Finding the most expensive book and the lowest-stock book
6. Flagging bulk orders (quantity > 1) and high-value orders (total > $20)
7. Advanced Queries (Business Insights)

## Multi-table joins and aggregations that answer deeper business questions:

1. Sales by genre — total units sold per genre, joining orders and books
2. Genre-level pricing — average price within the Fantasy genre
3. Customer loyalty — customers with 2 or more orders, using HAVING
4. Best-seller identification — the single most frequently ordered book
5. Category leaders — top 3 highest-priced books within a genre
6. Author performance — total quantity sold per author
7. Geographic spend analysis — cities linked to customers spending over $30
8. Top customers by revenue — ranking customers by total expenditure
9. Revenue concentration — total revenue contributed by the top-spending customers (a Pareto-style / "top N" concentration check often used to identify high-value customer segments)

## 💡 Key Analytical Skills Demonstrated
Designing a normalized relational schema with primary and foreign key constraints
Importing raw CSV data into a live SQL database
Translating open-ended business questions into precise SQL logic
Using joins to combine transactional and reference data for richer insight
Applying aggregate and grouping logic to summarize sales, revenue, and stock
Building toward customer-value segmentation (identifying top-spending customer cohorts)

## 🚀 How to Use
Clone this repository

bash
   git clone https://github.com/vaib712/Book-Store-Management-SQL.git
   
1. Create a PostgreSQL database (e.g., book_store)
2. Update the file paths in the COPY statements inside book_store.sql to point to your local copy of the CSV files
3. Run book_store.sql in your SQL client (pgAdmin, DBeaver, psql, etc.) to create the tables, load the data, and execute the analysis queries
📈 Potential Next Steps
Build a BI dashboard (Power BI / Tableau) on top of these queries for visual reporting
Add window functions (RANK(), NTILE()) for more granular customer segmentation
Extend the schema with a returns or reviews table for deeper post-purchase analysis
