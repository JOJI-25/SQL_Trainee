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