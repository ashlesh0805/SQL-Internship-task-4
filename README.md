# Task 4: E-Commerce Database Aggregation Queries

# Overview
This task uses an e-commerce database with three tables: `Customers`, `Products`, and `Orders`. The goal is to practice SQL aggregate functions, grouping, and filtering with `HAVING`.
The database contains sample data for customers, products, and their orders. It includes scenarios such as multiple customers buying the same product.

## Database Schema

# Customers
- `customer_id` (INTEGER, Primary Key)
- `customer_name` (VARCHAR)
- `email` (VARCHAR)

# Products
- `product_id` (INTEGER, Primary Key)
- `product_name` (VARCHAR)
- `category` (VARCHAR)
- `price` (DECIMAL)

# Orders
- `order_id` (INTEGER, Primary Key)
- `customer_id` (INTEGER, Foreign Key)
- `product_id` (INTEGER, Foreign Key)
- `quantity` (INTEGER)
- `order_date` (DATE)

# SQL Queries

The queries include:
1. Total number of customers.
2. Average product price.
3. Total sales (quantity × price).
4. Number of orders per customer.
5. Average order value per customer.
6. Sales by product category.
7. Categories with sales above 100,000.
8. Most expensive product in each category.

## How to Run

1. Create the database and tables using the provided SQL script.
2. Insert sample data for customers, products, and orders.
3. Run the Task 4 queries in your SQL client (e.g., VS Code, MySQL Workbench, or DB Fiddle).
4. Verify results with the expected output tables.

## Outcome
The queries return aggregated insights such as total customers, total and average sales, orders per customer, sales by category, and the highest-priced product in each category.
