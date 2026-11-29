-- Day 5: SQL JOIN practice dataset
-- Run the whole script in MySQL Workbench.
CREATE DATABASE IF NOT EXISTS day5_joins_practice;
USE day5_joins_practice;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(100) NOT NULL,
  city VARCHAR(50) NOT NULL
);

CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100) NOT NULL,
  category VARCHAR(50) NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT NOT NULL,
  order_date DATE NOT NULL,
  status VARCHAR(20) NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
  item_id INT PRIMARY KEY,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers (customer_id, customer_name, city) VALUES
(1, 'Rahim Ahmed', 'Dhaka'),
(2, 'Karim Hasan', 'Chattogram'),
(3, 'Sara Islam', 'Dhaka'),
(4, 'Nabila Akter', 'Sylhet'),
(5, 'Tanvir Hossain', 'Dhaka'),
(6, 'Mim Rahman', 'Rajshahi'),
(7, 'Fahim Chowdhury', 'Khulna'),
(8, 'Nusrat Jahan', 'Dhaka'),
(9, 'Sabbir Alam', 'Cumilla'),
(10, 'Tania Sultana', 'Chattogram'),
(11, 'Imran Kabir', 'Dhaka'),
(12, 'Rupa Das', 'Barishal');

INSERT INTO products (product_id, product_name, category, unit_price) VALUES
(201, 'Laptop', 'Electronics', 60000),
(202, 'Wireless Mouse', 'Electronics', 1200),
(203, 'Keyboard', 'Electronics', 2500),
(204, 'Headphones', 'Electronics', 4500),
(205, 'Office Chair', 'Furniture', 8500),
(206, 'Study Desk', 'Furniture', 15000),
(207, 'Bookshelf', 'Furniture', 7000),
(208, 'Water Bottle', 'Accessories', 600),
(209, 'Backpack', 'Accessories', 2200),
(210, 'Desk Lamp', 'Accessories', 1800),
(211, 'USB Hub', 'Electronics', 1600),
(212, 'Notebook Set', 'Accessories', 350);

INSERT INTO orders (order_id, customer_id, order_date, status) VALUES
(1001, 4, '2026-01-06', 'Completed'),
(1002, 1, '2026-03-22', 'Cancelled'),
(1003, 4, '2026-01-09', 'Completed'),
(1004, 11, '2026-03-17', 'Cancelled'),
(1005, 6, '2026-05-03', 'Completed'),
(1006, 8, '2026-07-02', 'Completed'),
(1007, 5, '2026-06-26', 'Completed'),
(1008, 4, '2026-07-01', 'Cancelled'),
(1009, 4, '2026-06-06', 'Refunded'),
(1010, 9, '2026-08-04', 'Completed'),
(1011, 8, '2026-08-03', 'Completed'),
(1012, 8, '2026-10-17', 'Cancelled'),
(1013, 8, '2026-10-19', 'Completed'),
(1014, 11, '2026-08-19', 'Completed'),
(1015, 2, '2026-09-09', 'Refunded'),
(1016, 1, '2026-04-11', 'Completed'),
(1017, 3, '2026-11-11', 'Refunded'),
(1018, 1, '2026-05-27', 'Completed'),
(1019, 3, '2026-02-21', 'Cancelled'),
(1020, 7, '2026-01-25', 'Completed'),
(1021, 9, '2026-06-01', 'Completed'),
(1022, 9, '2026-04-29', 'Completed'),
(1023, 9, '2026-07-01', 'Completed'),
(1024, 5, '2026-06-09', 'Completed'),
(1025, 11, '2026-06-12', 'Completed');

INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES
(1, 1001, 206, 2, 15000),
(2, 1001, 202, 2, 1200),
(3, 1002, 203, 1, 2500),
(4, 1002, 211, 2, 1600),
(5, 1003, 207, 1, 7000),
(6, 1003, 205, 3, 8500),
(7, 1004, 205, 1, 8500),
(8, 1005, 208, 1, 600),
(9, 1006, 203, 2, 2500),
(10, 1006, 210, 2, 1800),
(11, 1007, 201, 3, 60000),
(12, 1007, 201, 2, 60000),
(13, 1008, 210, 2, 1800),
(14, 1009, 210, 2, 1800),
(15, 1010, 205, 3, 8500),
(16, 1010, 202, 3, 1200),
(17, 1010, 201, 1, 60000),
(18, 1011, 211, 2, 1600),
(19, 1011, 207, 2, 7000),
(20, 1012, 210, 3, 1800),
(21, 1013, 210, 2, 1800),
(22, 1013, 205, 3, 8500),
(23, 1014, 207, 2, 7000),
(24, 1015, 211, 2, 1600),
(25, 1016, 207, 3, 7000),
(26, 1016, 201, 1, 60000),
(27, 1016, 205, 1, 8500),
(28, 1017, 209, 2, 2200),
(29, 1017, 206, 1, 15000),
(30, 1018, 210, 2, 1800),
(31, 1018, 208, 2, 600),
(32, 1018, 201, 3, 60000),
(33, 1019, 204, 2, 4500),
(34, 1019, 201, 1, 60000),
(35, 1020, 209, 3, 2200),
(36, 1020, 202, 3, 1200),
(37, 1020, 210, 2, 1800),
(38, 1021, 203, 2, 2500),
(39, 1021, 202, 2, 1200),
(40, 1022, 208, 3, 600),
(41, 1022, 210, 3, 1800),
(42, 1023, 208, 3, 600),
(43, 1023, 202, 2, 1200),
(44, 1023, 210, 1, 1800),
(45, 1024, 203, 3, 2500),
(46, 1025, 208, 1, 600),
(47, 1025, 211, 1, 1600),
(48, 1025, 210, 3, 1800);

-- Quick checks
SELECT COUNT(*) AS customers FROM customers;
SELECT COUNT(*) AS products FROM products;
SELECT COUNT(*) AS orders FROM orders;
SELECT COUNT(*) AS order_items FROM order_items;

SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM products;
SELECT * FROM order_items;


SELECT o.order_id, c.customer_name, c.city, 
o.order_date, o.status
FROM customers c
INNER JOIN orders o
	on c.customer_id = o.customer_id
WHERE o.status = 'Completed';

SELECT c.customer_id, c.customer_name, c.city, 
count(o.order_id)
FROM customers c
LEFT JOIN orders o
	on c.customer_id = o.customer_id
GROUP BY c.customer_id;