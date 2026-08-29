-- Create the customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    country VARCHAR(50),
    age INT
);

-- Create the orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Insert data into customers table
INSERT INTO customers (customer_id, customer_name, country, age) VALUES
(1, 'Arun', 'India', 24),
(2, 'Priya', 'India', 31),
(3, 'John', 'USA', 28),
(4, 'Sara', 'UK', 35),
(5, 'Ravi', 'India', 42),
(6, 'Emma', 'USA', 22);

-- Insert data into orders table
INSERT INTO orders (order_id, customer_id, order_date, amount) VALUES
(101, 1, '2026-01-05', 2500),
(102, 2, '2026-01-07', 1200),
(103, 1, '2026-01-15', 800),
(104, 3, '2026-02-02', 3200),
(105, 4, '2026-02-10', 1500),
(106, 5, '2026-02-15', 4500),
(107, 2, '2026-02-20', 700),
(108, 6, '2026-03-01', 2100);

--1.) High-Value Orders
SELECT * FROM Orders 
WHERE amount > 2000

--2.) Indian Customers
SELECT 
    b.customer_id, 
    b.customer_name, 
    b.country, 
    b.age 
FROM orders a
JOIN customers b 
    ON a.customer_id = b.customer_id
WHERE b.country = 'India';

--3.) Customer Spending
 select customer_id,SUM(amount) as total_spend
 from orders
 GROUP BY customer_id
 ORDER BY total_spend

 -- 4 — Premium Customers
 SELECT 
    customer_id, 
    SUM(amount) AS total_spend
FROM orders
GROUP BY customer_id
HAVING SUM(amount) > 3000
ORDER BY total_spend;

--5.)March Orders

SELECT 
    order_id, 
    customer_id, 
    order_date, 
    amount 
FROM orders
WHERE order_date >= '2026-03-01' 
  AND order_date <= '2026-03-31'
ORDER BY order_date ASC;

--6.) Order Statistics

SELECT 
    COUNT(order_id) AS total_orders, 
    SUM(amount) AS total_amount, 
    AVG(amount) AS average_amount, 
    MAX(amount) AS highest_amount, 
    MIN(amount) AS lowest_amount 
FROM orders;

-- Customer Order Count
SELECT customer_id,COUNT(order_id) AS total_order,
COUNT(amount) as total_amount
from orders
GROUP BY customer_id
ORDER BY total_order DESC,total_amount DESC

--- Large-Spending Customers

SELECT 
    b.customer_id, 
    b.customer_name, 
    SUM(a.amount) AS total_spent
FROM orders a
JOIN customers b ON a.customer_id = b.customer_id
GROUP BY b.customer_id, b.customer_name
HAVING SUM(a.amount) >= 2000
ORDER BY total_spent DESC;

-- Customer Order Details
SELECT 
a.order_id,
b.customer_name,
b.country,
a.order_date,
a.amount
from orders a
join customers b on a.customer_id = b.customer_id
ORDER BY a.order_id