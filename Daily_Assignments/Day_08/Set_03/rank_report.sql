-- DAY 08 Set 03 Task 02
-- Name: Vishrudh N
-- Batch: 9
USE retail_inventory_reservation;
SELECT c.category_name, p.product_name, p.stock,
 (SELECT AVG(p2.stock) FROM products p2 WHERE p2.category_id = p.category_id) AS average_stock
FROM products p JOIN categories c ON p.category_id = c.category_id
WHERE p.stock < (SELECT AVG(p2.stock) FROM products p2 WHERE p2.category_id = p.category_id)
ORDER BY c.category_name, p.stock;

-- DAY 08 Set 03 Task 03
-- Name: Vishrudh N
-- Batch: 9
WITH ranked_products AS (
 SELECT c.category_name, p.product_name, SUM(ol.quantity) AS total_sales,
 ROW_NUMBER() OVER (PARTITION BY c.category_id ORDER BY SUM(ol.quantity) DESC, p.product_id) AS sales_rank
 FROM order_lines ol JOIN products p ON ol.product_id = p.product_id
 JOIN categories c ON p.category_id = c.category_id
 JOIN orders o ON ol.order_id = o.order_id
 WHERE o.payment_status = 'Paid'
 GROUP BY c.category_id, c.category_name, p.product_id, p.product_name
)
SELECT category_name, product_name, total_sales, sales_rank
FROM ranked_products WHERE sales_rank <= 3 ORDER BY category_name, sales_rank;

-- DAY 08 Set 03 Task 04
-- Name: Vishrudh N
-- Batch: 9
-- Compares recorded sales months; months without paid sales are omitted.
WITH monthly_sales AS (
 SELECT p.product_id, p.product_name, DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
 SUM(ol.quantity) AS total_sales
 FROM order_lines ol JOIN products p ON ol.product_id = p.product_id
 JOIN orders o ON ol.order_id = o.order_id
 WHERE o.payment_status = 'Paid'
 GROUP BY p.product_id, p.product_name, DATE_FORMAT(o.order_date, '%Y-%m')
), sales_comparison AS (
 SELECT *, LAG(total_sales) OVER (PARTITION BY product_id ORDER BY sales_month) AS previous_month_sales,
 LEAD(total_sales) OVER (PARTITION BY product_id ORDER BY sales_month) AS next_month_sales
 FROM monthly_sales
)
SELECT product_name, sales_month, total_sales, previous_month_sales, next_month_sales,
 total_sales - previous_month_sales AS sales_change
FROM sales_comparison ORDER BY product_id, sales_month;
