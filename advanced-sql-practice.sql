
-- Used the script from the lesson, corrected data to create tables and data 
-- corrected SQL statements
--    removed email column in insert to customers
--    corrected id in insert to orders
--    added customer_id in insert to orders

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50)
);

CREATE TABLE orders (
    id INT PRIMARY KEY,
    customer_id INT NULL,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

INSERT INTO customers (id, first_name, last_name) VALUES
(1, 'John', 'Doe'),
(2, 'Jane', 'Smith'),
(3, 'Alice', 'Smith'),
(4, 'Bob', 'Brown');

INSERT INTO orders (id, customer_id, order_date, total_amount) VALUES
(1, 1, '2023-01-01', 100.00),
(2, 1, '2023-02-01', 150.00),
(3, 2, '2023-01-01', 200.00),
(4, 3, '2023-04-01', 250.00),
(5, 3, '2023-04-01', 300.00),
(6, NULL, '2023-04-01', 100.00);

-- verified data in customers table
SELECT * FROM customers;

-- verified data in orders table
SELECT * FROM orders;

-- Select using GROUP BY clause
SELECT customer_id, sum(total_amount) AS total_spent
FROM orders
GROUP BY customer_id;

-- Select using GROUP BY and WHERE clause
SELECT customer_id, sum(total_amount) AS total_spent
FROM orders
WHERE total_amount > 200
GROUP BY customer_id;

-- Select using GROUP BY and HAVING clause
SELECT customer_id, sum(total_amount) AS total_spent
FROM orders
GROUP BY customer_id
HAVING sum(total_amount) > 200;

-- Select columns from orders and customers tables using INNER JOIN
SELECT orders.id, customers.first_name, customers.last_name, orders.order_date, orders.total_amount
FROM orders
INNER JOIN customers ON orders.customer_id = customers.id;

-- Select columns from orders and customers tables using LEFT JOIN
SELECT orders.id, customers.first_name, customers.last_name, orders.order_date, orders.total_amount
FROM orders
LEFT JOIN customers on orders.customer_id = customers.id;

-- Select using Scalar subquery
SELECT id, order_date, total_amount
FROM orders
WHERE total_amount >= (SELECT AVG(total_amount) FROM orders);

-- Select using Column subquery
SELECT id, order_date, total_amount, customer_id
FROM orders
WHERE customer_id IN (SELECT id FROM customers WHERE last_name = 'Smith');

-- Select using Table subquery
SELECT order_date
FROM (SELECT id, order_date, total_amount FROM orders) AS order_summary;

