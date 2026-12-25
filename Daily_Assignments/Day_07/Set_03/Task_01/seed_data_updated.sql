-- DAY 07 Set 03 - Updated sample data
-- Run after schema.sql. Existing primary keys are preserved.
-- Missing rows are inserted; existing rows are not overwritten.
-- Check warnings and counts after execution.

USE retail_returns;

INSERT IGNORE INTO customers VALUES
(1, 'Arun', 'Kumar'),
(2, 'Priya', 'Devi'),
(3, 'Karthik', 'Raj'),
(4, 'Meena', 'Ravi'),
(5, 'Vijay', 'Kumar'),
(6, 'Divya', 'Sri'),
(7, 'Sathish', 'Babu'),
(8, 'Ramesh', 'Kumar'),
(9, 'Anitha', 'Raj'),
(10, 'Kavya', 'Devi');

INSERT IGNORE INTO products VALUES
(1, 'T Shirt', 500),
(2, 'Jeans', 800),
(3, 'Shoes', 1200),
(4, 'Backpack', 1500),
(5, 'Headphones', 2000),
(6, 'Mug', 300),
(7, 'Keyboard', 600),
(8, 'Mouse', 900),
(9, 'Jacket', 1100),
(10, 'Notebook', 250);

INSERT IGNORE INTO stores VALUES
(1, 'Chennai Store', 'East'),
(2, 'Madurai Store', 'East'),
(3, 'Trichy Store', 'East'),
(4, 'Coimbatore Store', 'West'),
(5, 'Salem Store', 'West'),
(6, 'Erode Store', 'West');

INSERT IGNORE INTO employees VALUES
(1, 'Ravi', 1, NULL),
(2, 'Lakshmi', 4, NULL);

INSERT IGNORE INTO employees VALUES
(3, 'Anand', 1, 1),
(4, 'Deepa', 2, 1),
(5, 'Manoj', 3, 1),
(6, 'Suresh', 4, 2),
(7, 'Kavitha', 5, 2),
(8, 'Nisha', 6, 2),
(9, 'Bala', 1, 3),
(10, 'Rekha', 4, 6);

INSERT IGNORE INTO sales VALUES
(1, 1, 1, 1, 6, '2026-12-01'),
(2, 2, 2, 2, 7, '2026-12-02'),
(3, 3, 3, 3, 8, '2026-12-03'),
(4, 4, 4, 4, 5, '2026-12-04'),
(5, 5, 5, 5, 6, '2026-12-05'),
(6, 6, 6, 1, 7, '2026-12-06'),
(7, 7, 7, 2, 8, '2026-12-07'),
(8, 8, 8, 3, 5, '2026-12-08'),
(9, 9, 9, 4, 6, '2026-12-09'),
(10, 1, 10, 5, 7, '2026-12-10'),
(11, 2, 1, 1, 8, '2026-12-11'),
(12, 3, 2, 2, 5, '2026-12-12'),
(13, 4, 3, 3, 6, '2026-12-13'),
(14, 5, 4, 4, 7, '2026-12-14'),
(15, 6, 5, 5, 8, '2026-12-15'),
(16, 7, 6, 1, 5, '2026-12-01'),
(17, 8, 7, 2, 6, '2026-12-02'),
(18, 9, 8, 3, 7, '2026-12-03'),
(19, 1, 9, 4, 8, '2026-12-04'),
(20, 2, 10, 5, 5, '2026-12-05'),
(21, 3, 1, 1, 6, '2026-12-06'),
(22, 4, 2, 2, 7, '2026-12-07'),
(23, 5, 3, 3, 8, '2026-12-08'),
(24, 6, 4, 4, 5, '2026-12-09'),
(25, 7, 5, 5, 6, '2026-12-10'),
(26, 8, 6, 1, 7, '2026-12-11'),
(27, 9, 7, 2, 8, '2026-12-12'),
(28, 1, 8, 3, 5, '2026-12-13'),
(29, 2, 9, 4, 6, '2026-12-14'),
(30, 3, 10, 5, 7, '2026-12-15');

INSERT IGNORE INTO returns VALUES
(1, 1, 3, '2026-12-18'),
(2, 2, 2, '2026-12-18'),
(3, 3, 4, '2026-12-18'),
(4, 4, 1, '2026-12-18'),
(5, 5, 3, '2026-12-18'),
(6, 6, 1, '2026-12-18'),
(7, 7, 2, '2026-12-18'),
(8, 8, 1, '2026-12-18'),
(9, 11, 2, '2026-12-18'),
(10, 12, 3, '2026-12-18'),
(11, 13, 2, '2026-12-18'),
(12, 14, 2, '2026-12-18'),
(13, 15, 1, '2026-12-18'),
(14, 16, 2, '2026-12-18'),
(15, 17, 1, '2026-12-18');

INSERT IGNORE INTO refunds VALUES
(1, 1, 1500, '2026-12-20'),
(2, 2, 1600, '2026-12-20'),
(3, 3, 4800, '2026-12-20'),
(4, 4, 1500, '2026-12-20'),
(5, 5, 6000, '2026-12-20'),
(6, 6, 300, '2026-12-20'),
(7, 7, 1200, '2026-12-20'),
(8, 9, 1000, '2026-12-20'),
(9, 10, 2400, '2026-12-20'),
(10, 11, 2400, '2026-12-20'),
(11, 13, 2000, '2026-12-20'),
(12, NULL, 150, '2026-12-20');

-- Refund 12 is an intentionally unlinked refund for the NOT IN NULL demonstration.

-- Verify record counts
SELECT COUNT(*) AS customers_count FROM customers;
SELECT COUNT(*) AS products_count FROM products;
SELECT COUNT(*) AS stores_count FROM stores;
SELECT COUNT(*) AS employees_count FROM employees;
SELECT COUNT(*) AS sales_count FROM sales;
SELECT COUNT(*) AS returns_count FROM returns;
SELECT COUNT(*) AS refunds_count FROM refunds;
