-- Drop tables if they already exist
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;

-- Customers Table
CREATE TABLE Customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    email VARCHAR(100)
);

-- Products Table
CREATE TABLE Products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL
);

-- Orders Table
CREATE TABLE Orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    product_id INTEGER,
    quantity INTEGER NOT NULL,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);



-- Customers
INSERT INTO Customers (customer_id, customer_name, email) VALUES
(1, 'Ashlesh', 'ashlesh@email.com'),
(2, 'Sony', 'sony@email.com'),
(3, 'Gagana', 'gagana@email.com'),
(4, 'Hasvitha', 'hasvitha@email.com'),
(5, 'Rohit', 'rohit@email.com'),
(6, 'Ananya', 'ananya@email.com'),
(7, 'Kiran', 'kiran@email.com'),
(8, 'Meghana', 'meghana@email.com');

-- Products
INSERT INTO Products (product_id, product_name, category, price) VALUES
(101, 'iPhone 15', 'Mobile', 75000),
(102, 'Samsung Galaxy S23', 'Mobile', 65000),
(103, 'MacBook Air', 'Laptop', 120000),
(104, 'Dell Inspiron', 'Laptop', 85000),
(105, 'Sony Headphones', 'Accessories', 8000),
(106, 'Logitech Mouse', 'Accessories', 1500),
(107, 'Apple Watch', 'Wearables', 35000),
(108, 'Samsung Watch', 'Wearables', 25000);

-- Orders
INSERT INTO Orders (order_id, customer_id, product_id, quantity, order_date) VALUES
(1001, 1, 101, 1, '2025-09-20'),  -- Ashlesh bought iPhone
(1002, 2, 101, 1, '2025-09-21'),  -- Sony bought iPhone
(1003, 3, 105, 2, '2025-09-22'),  -- Gagana bought 2 Headphones
(1004, 4, 104, 1, '2025-09-22'),  -- Hasvitha bought Dell Laptop
(1005, 1, 106, 3, '2025-09-23'),  -- Ashlesh bought 3 Mice
(1006, 5, 107, 1, '2025-09-24'),  -- Rohit bought Apple Watch
(1007, 6, 108, 2, '2025-09-24'),  -- Ananya bought 2 Samsung Watches
(1008, 7, 102, 1, '2025-09-25');  -- Kiran bought Samsung Galaxy


-- 1. Total number of customers
SELECT COUNT(*) AS total_customers
FROM Customers;

-- 2. Average product price
SELECT AVG(price) AS avg_price
FROM Products;

-- 3. Total sales (quantity × price)
SELECT SUM(o.quantity * p.price) AS total_sales
FROM Orders o
JOIN Products p ON o.product_id = p.product_id;

-- 4. Number of orders per customer
SELECT c.customer_name, COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name;

-- 5. Average order value per customer
SELECT c.customer_name, AVG(o.quantity * p.price) AS avg_order_value
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Products p ON o.product_id = p.product_id
GROUP BY c.customer_name;

-- 6. Sales by product category
SELECT p.category, SUM(o.quantity * p.price) AS total_sales
FROM Orders o
JOIN Products p ON o.product_id = p.product_id
GROUP BY p.category;

-- 7. Categories with sales above 100000
SELECT p.category, SUM(o.quantity * p.price) AS total_sales
FROM Orders o
JOIN Products p ON o.product_id = p.product_id
GROUP BY p.category
HAVING SUM(o.quantity * p.price) > 100000;

-- 8. Most expensive product in each category
SELECT category, MAX(price) AS highest_price
FROM Products
GROUP BY category;