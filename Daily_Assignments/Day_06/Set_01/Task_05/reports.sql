-- DAY 06 Set 01 - Retail Sales Reporting
-- Name: Vishrudh N
-- Batch: 9

USE retail_sales;

-- Task 01: Reporting queries

-- 1. Top 5 products by revenue
SELECT p.product_name, SUM(oi.quantity * oi.unit_price) AS revenue
FROM products p, order_items oi
WHERE p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC
LIMIT 5;

-- 2. Month-wise sales
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,
       SUM(oi.quantity * oi.unit_price) AS sales
FROM orders o, order_items oi
WHERE o.order_id = oi.order_id
GROUP BY month
ORDER BY month;

-- 3. Customers with more than three orders
SELECT customer_id, COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 3;

-- 4. Average basket value per city
SELECT c.city,
       ROUND(SUM(oi.quantity * oi.unit_price) /
       COUNT(DISTINCT o.order_id), 2) AS average_basket
FROM customers c, orders o, order_items oi
WHERE c.customer_id = o.customer_id
AND o.order_id = oi.order_id
GROUP BY c.city;

-- 5. Orders without payment
SELECT o.order_id, o.order_date
FROM orders o
LEFT JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;

-- 6. Customers with no orders
SELECT c.customer_id, c.first_name, c.last_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- 7. Product-category revenue share
SELECT p.category,
       SUM(oi.quantity * oi.unit_price) AS revenue,
       ROUND(SUM(oi.quantity * oi.unit_price) * 100 /
       (SELECT SUM(quantity * unit_price) FROM order_items), 2) AS percentage
FROM products p, order_items oi
WHERE p.product_id = oi.product_id
GROUP BY p.category;

-- 8. Day with the highest sales
SELECT o.order_date, SUM(oi.quantity * oi.unit_price) AS sales
FROM orders o, order_items oi
WHERE o.order_id = oi.order_id
GROUP BY o.order_date
ORDER BY sales DESC
LIMIT 1;

-- Task 02: String, date and mathematical functions

-- 9. UPPER
SELECT UPPER(first_name) AS first_name,
       UPPER(last_name) AS last_name
FROM customers;

-- 10. CONCAT
SELECT customer_id,
       CONCAT(first_name, ' ', last_name) AS full_name
FROM customers;

-- 11. DATEDIFF
SELECT order_id, order_date, delivery_date,
       DATEDIFF(delivery_date, order_date) AS delivery_days
FROM orders LIMIT 5;

-- 12. DATE_FORMAT
SELECT order_id,
       DATE_FORMAT(order_date, '%d %M %Y') AS formatted_date
FROM orders;

-- 13. ROUND
SELECT order_id,
       ROUND(SUM(quantity * unit_price), 2) AS total_amount
FROM order_items
GROUP BY order_id;

-- Task 03: NULL behaviour

-- 14. COUNT(*) and COUNT(column)
SELECT COUNT(*) AS total_orders,
       COUNT(delivery_date) AS delivered_orders
FROM orders;

-- 15. NULL payment amounts
SELECT o.order_id, p.amount
FROM orders o
LEFT JOIN payments p ON o.order_id = p.order_id;

-- 16. COUNT, SUM and AVG with NULL values
SELECT COUNT(*) AS total_orders,
       COUNT(p.amount) AS paid_orders,
       SUM(p.amount) AS total_payment,
       AVG(p.amount) AS average_payment
FROM orders o
LEFT JOIN payments p ON o.order_id = p.order_id;

-- Task 04: WHERE and HAVING

-- 17. WHERE filters rows before grouping
SELECT customer_id, COUNT(*) AS total_orders
FROM orders
WHERE customer_id = 1
GROUP BY customer_id;

-- 18. HAVING filters results after grouping
SELECT customer_id, COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 3;
