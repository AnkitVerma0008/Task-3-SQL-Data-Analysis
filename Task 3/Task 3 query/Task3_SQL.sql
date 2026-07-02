CREATE DATABASE ecommerce_dd;
use ecommerce_db;
CREATE TABLE customers (
customer_id INT PRIMARY KEY,
customer_name VARCHAR(100),
city VARCHAR(50),
state VARCHAR(50));
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
SHOW TABLES;
INSERT INTO customers VALUES
(1,'Ankit Verma','Mumbai','Maharashtra'),
(2,'Rahul Sharma','Delhi','Delhi'),
(3,'Priya Singh','Bangalore','Karnataka'),
(4,'Amit Kumar','Pune','Maharashtra'),
(5,'Neha Patel','Ahmedabad','Gujarat');
INSERT INTO products VALUES
(101,'Laptop','Electronics',55000),
(102,'Smartphone','Electronics',25000),
(103,'Headphones','Accessories',2000),
(104,'Office Chair','Furniture',7000),
(105,'Study Table','Furniture',9000);
INSERT INTO orders VALUES
(1001,1,'2025-01-10'),
(1002,2,'2025-01-15'),
(1003,3,'2025-02-05'),
(1004,4,'2025-02-18'),
(1005,5,'2025-03-01');
INSERT INTO order_details VALUES
(1,1001,101,1,55000),
(2,1002,102,2,50000),
(3,1003,103,3,6000),
(4,1004,104,1,7000),
(5,1005,105,2,18000);
select * from orders;
select * from customers;
select * from products;
SELECT *
FROM products
WHERE price > 5000;
SELECT *
FROM customers
WHERE state = 'Maharashtra';
SELECT *
FROM products
ORDER BY price DESC;
SELECT *
FROM customers
ORDER BY customer_name ASC;
SELECT category,
COUNT(*) AS Total_Products
FROM products
GROUP BY category;
SELECT product_id,
SUM(total_amount) AS Total_Sales
FROM order_details
GROUP BY product_id;
SELECT SUM(total_amount) AS Total_Revenue
FROM order_details;
SELECT AVG(total_amount) AS Average_Order_Value
FROM order_details;
SELECT
    o.order_id,
    c.customer_name,
    o.order_date
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id;
SELECT
    c.customer_name,
    o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;