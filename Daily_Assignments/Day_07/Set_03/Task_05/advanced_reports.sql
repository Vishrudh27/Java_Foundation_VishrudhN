-- DAY 07 Set 03 - Retail Returns and Refunds
-- Name: Vishrudh N
-- Batch: 9
USE retail_returns;

-- TASK 01: Business queries
-- 1. Products with return rate above 10%
SELECT p.product_name, SUM(s.quantity) AS total_sold,
SUM(COALESCE(r.return_quantity, 0)) AS total_returned,
ROUND(SUM(COALESCE(r.return_quantity, 0)) * 100.0 / SUM(s.quantity), 2) AS return_rate
FROM products p JOIN sales s ON p.product_id = s.product_id
LEFT JOIN (SELECT sale_id, SUM(quantity) AS return_quantity FROM returns GROUP BY sale_id) r
ON s.sale_id = r.sale_id
GROUP BY p.product_id, p.product_name HAVING return_rate > 10;

-- 2. Customers with at least one unrefunded return
SELECT DISTINCT c.customer_id, c.first_name, c.last_name
FROM customers c JOIN sales s ON c.customer_id = s.customer_id
JOIN returns r ON s.sale_id = r.sale_id
LEFT JOIN refunds f ON r.return_id = f.return_id
WHERE f.refund_id IS NULL;

-- 3. Store with highest refund value
SELECT st.store_name, SUM(f.refund_amount) AS total_refund
FROM stores st JOIN sales s ON st.store_id = s.store_id
JOIN returns r ON s.sale_id = r.sale_id
JOIN refunds f ON r.return_id = f.return_id
GROUP BY st.store_id, st.store_name ORDER BY total_refund DESC LIMIT 1;

-- 4. Employees and managers
SELECT e.employee_name, m.employee_name AS manager_name
FROM employees e LEFT JOIN employees m ON e.manager_id = m.employee_id;

-- 5. Products never returned
SELECT p.product_id, p.product_name FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
LEFT JOIN returns r ON s.sale_id = r.sale_id
GROUP BY p.product_id, p.product_name HAVING COUNT(r.return_id) = 0;

-- 6. Customers returning more than one unit
SELECT c.customer_id, c.first_name, c.last_name, SUM(r.quantity) AS total_returned
FROM customers c JOIN sales s ON c.customer_id = s.customer_id
JOIN returns r ON s.sale_id = r.sale_id
GROUP BY c.customer_id, c.first_name, c.last_name HAVING SUM(r.quantity) > 1;

-- 7. Total refund for each store
SELECT st.store_name, COALESCE(SUM(f.refund_amount), 0) AS total_refund
FROM stores st LEFT JOIN sales s ON st.store_id = s.store_id
LEFT JOIN returns r ON s.sale_id = r.sale_id
LEFT JOIN refunds f ON r.return_id = f.return_id
GROUP BY st.store_id, st.store_name;

-- 8. All stores with return details
SELECT st.store_name, r.return_id, r.quantity, r.return_date
FROM returns r JOIN sales s ON r.sale_id = s.sale_id
RIGHT JOIN stores st ON s.store_id = st.store_id;

-- 9. Return details with customer and product names
SELECT r.return_id, c.first_name, c.last_name, p.product_name, r.quantity, r.return_date
FROM returns r JOIN sales s ON r.sale_id = s.sale_id
JOIN customers c ON s.customer_id = c.customer_id
JOIN products p ON s.product_id = p.product_id;

-- 10. Total returned quantity per product
SELECT p.product_name, COALESCE(SUM(r.quantity), 0) AS total_returned
FROM products p LEFT JOIN sales s ON p.product_id = s.product_id
LEFT JOIN returns r ON s.sale_id = r.sale_id
GROUP BY p.product_id, p.product_name;

-- TASK 02: NULL pitfall
-- NOT IN: intentionally demonstrates the NULL issue
SELECT r.return_id, r.sale_id, r.quantity FROM returns r
WHERE r.return_id NOT IN (SELECT return_id FROM refunds);

-- Corrected using NOT EXISTS
SELECT r.return_id, r.sale_id, r.quantity FROM returns r
WHERE NOT EXISTS (SELECT f.refund_id FROM refunds f WHERE f.return_id = r.return_id);

-- TASK 03: ANY and ALL
-- Greater than at least one other store in the same region
WITH store_refunds AS (
    SELECT st.store_id, st.store_name, st.region, COALESCE(SUM(f.refund_amount), 0) AS total_refund
    FROM stores st LEFT JOIN sales s ON st.store_id = s.store_id
    LEFT JOIN returns r ON s.sale_id = r.sale_id
    LEFT JOIN refunds f ON r.return_id = f.return_id
    GROUP BY st.store_id, st.store_name, st.region
)
SELECT a.store_name, a.region, a.total_refund FROM store_refunds a
WHERE a.total_refund > ANY (
    SELECT b.total_refund FROM store_refunds b
    WHERE a.region = b.region AND a.store_id != b.store_id
);

-- Greater than all other stores in the same region
WITH store_refunds AS (
    SELECT st.store_id, st.store_name, st.region, COALESCE(SUM(f.refund_amount), 0) AS total_refund
    FROM stores st LEFT JOIN sales s ON st.store_id = s.store_id
    LEFT JOIN returns r ON s.sale_id = r.sale_id
    LEFT JOIN refunds f ON r.return_id = f.return_id
    GROUP BY st.store_id, st.store_name, st.region
)
SELECT a.store_name, a.region, a.total_refund FROM store_refunds a
WHERE a.total_refund > ALL (
    SELECT b.total_refund FROM store_refunds b
    WHERE a.region = b.region AND a.store_id != b.store_id
);

-- TASK 04: Nested subqueries
-- Stores with refunds above average
SELECT st.store_name, COALESCE(SUM(f.refund_amount), 0) AS total_refund
FROM stores st LEFT JOIN sales s ON st.store_id = s.store_id
LEFT JOIN returns r ON s.sale_id = r.sale_id
LEFT JOIN refunds f ON r.return_id = f.return_id
GROUP BY st.store_id, st.store_name
HAVING total_refund > (
    SELECT AVG(total) FROM (
        SELECT COALESCE(SUM(f.refund_amount), 0) AS total
        FROM stores st LEFT JOIN sales s ON st.store_id = s.store_id
        LEFT JOIN returns r ON s.sale_id = r.sale_id
        LEFT JOIN refunds f ON r.return_id = f.return_id
        GROUP BY st.store_id
    ) a
);

-- Products with returned quantities above average
SELECT p.product_name, COALESCE(SUM(r.quantity), 0) AS total_returned
FROM products p LEFT JOIN sales s ON p.product_id = s.product_id
LEFT JOIN returns r ON s.sale_id = r.sale_id
GROUP BY p.product_id, p.product_name
HAVING total_returned > (
    SELECT AVG(total) FROM (
        SELECT COALESCE(SUM(r.quantity), 0) AS total
        FROM products p LEFT JOIN sales s ON p.product_id = s.product_id
        LEFT JOIN returns r ON s.sale_id = r.sale_id
        GROUP BY p.product_id
    ) a
);

-- TASK 05: See Task_05_Performance_Explanation.md
