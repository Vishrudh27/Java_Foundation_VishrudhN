-- DAY 06 Set 03 - Telecom Usage and Billing
-- Name: Vishrudh N
-- Batch: 9
USE telecom_billing;

-- Task 01
-- 1. Total call minutes per plan
SELECT p.plan_name, SUM(c.call_minutes) AS total_minutes
FROM plans p, subscribers s, call_records c
WHERE p.plan_id = s.plan_id
AND s.subscriber_id = c.subscriber_id
GROUP BY p.plan_name;

-- 2. Subscribers exceeding their data limit
SELECT s.subscriber_id, s.first_name, p.data_limit,
DATE_FORMAT(c.usage_date, '%Y-%m') AS month,
SUM(c.data_used) AS total_data
FROM subscribers s, plans p, call_records c
WHERE s.plan_id = p.plan_id
AND s.subscriber_id = c.subscriber_id
GROUP BY s.subscriber_id, s.first_name, p.data_limit, month
HAVING SUM(c.data_used) > p.data_limit;

-- 3. Month-wise revenue
SELECT DATE_FORMAT(invoice_date, '%Y-%m') AS month,
SUM(amount) AS revenue
FROM invoices
WHERE status = 'Paid'
GROUP BY month
ORDER BY month;

-- 4. Invoices overdue by more than 15 days
SELECT invoice_number, due_date, amount,
DATEDIFF(CURDATE(), due_date) AS overdue_days
FROM invoices
WHERE status = 'Unpaid'
AND DATEDIFF(CURDATE(), due_date) > 15;

-- 5. Subscribers with no usage
SELECT s.subscriber_id, s.first_name, s.last_name
FROM subscribers s
LEFT JOIN call_records c
ON s.subscriber_id = c.subscriber_id
WHERE c.record_id IS NULL;

-- 6. ARPU by circle
SELECT s.circle,
ROUND(SUM(IFNULL(i.amount, 0)) /
COUNT(DISTINCT s.subscriber_id), 2) AS arpu
FROM subscribers s
LEFT JOIN invoices i
ON s.subscriber_id = i.subscriber_id
AND i.status = 'Paid'
GROUP BY s.circle;

-- 7. Plan popularity
SELECT p.plan_name,
COUNT(s.subscriber_id) AS total_subscribers
FROM plans p
LEFT JOIN subscribers s
ON p.plan_id = s.plan_id
GROUP BY p.plan_name
ORDER BY total_subscribers DESC;

-- 8. Top 10 data consumers
SELECT s.subscriber_id, s.first_name,
SUM(c.data_used) AS total_data
FROM subscribers s, call_records c
WHERE s.subscriber_id = c.subscriber_id
GROUP BY s.subscriber_id, s.first_name
ORDER BY total_data DESC
LIMIT 10;

-- Task 02
-- 1. Format invoice numbers
SELECT invoice_number,
CONCAT('INV-', SUBSTRING(invoice_number, 4)) AS formatted_invoice
FROM invoices;

-- 2. Format invoice dates
SELECT invoice_number,
DATE_FORMAT(invoice_date, '%d %M %Y') AS formatted_date
FROM invoices;

-- 3. Calculate remaining days
SELECT invoice_number, due_date,
DATEDIFF(due_date, CURDATE()) AS remaining_days
FROM invoices;

-- 4. Calculate due-date status
SELECT invoice_number, due_date, status,
CASE
    WHEN status = 'Paid' THEN 'Paid'
    WHEN due_date < CURDATE() THEN 'Overdue'
    WHEN due_date = CURDATE() THEN 'Due Today'
    ELSE 'Pending'
END AS due_status
FROM invoices;

-- Task 03
-- 1. Display usage records including missing usage
SELECT s.subscriber_id, s.first_name, c.data_used
FROM subscribers s
LEFT JOIN call_records c
ON s.subscriber_id = c.subscriber_id;

-- 2. SUM and AVG without handling NULL
SELECT s.subscriber_id, s.first_name,
SUM(c.data_used) AS total_data,
AVG(c.data_used) AS average_data
FROM subscribers s
LEFT JOIN call_records c
ON s.subscriber_id = c.subscriber_id
GROUP BY s.subscriber_id, s.first_name;

-- 3. Handle NULL using IFNULL
SELECT s.subscriber_id, s.first_name,
SUM(IFNULL(c.data_used, 0)) AS total_data,
AVG(IFNULL(c.data_used, 0)) AS average_data
FROM subscribers s
LEFT JOIN call_records c
ON s.subscriber_id = c.subscriber_id
GROUP BY s.subscriber_id, s.first_name;

-- Task 04
-- Revenue per plan and circle
SELECT p.plan_name, s.circle,
SUM(i.amount) AS total_revenue
FROM plans p, subscribers s, invoices i
WHERE p.plan_id = s.plan_id
AND s.subscriber_id = i.subscriber_id
AND i.status = 'Paid'
GROUP BY p.plan_name, s.circle;
