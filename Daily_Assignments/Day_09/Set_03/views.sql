-- DAY 09 Set 03 Task 01
-- Name: Vishrudh N
-- Batch: 9
-- Telecom Low-Balance Follow-up
-- Run after day09_set03_telecom_setup.sql.

USE telecom_low_balance;

-- I used this view to show only prepaid users without sensitive columns.
CREATE OR REPLACE VIEW vw_prepaid_subscribers AS
SELECT s.subscriber_id, s.subscriber_name, p.plan_name,
       p.plan_type, s.balance, s.validity_date
FROM subscribers s
JOIN plans p ON s.plan_id = p.plan_id
WHERE p.plan_type = 'PREPAID';

SELECT * FROM vw_prepaid_subscribers
ORDER BY subscriber_id;

-- I used LEFT JOIN to include subscribers without recharge history.
CREATE OR REPLACE VIEW vw_recharge_summary AS
SELECT s.subscriber_id, s.subscriber_name,
       COUNT(r.recharge_id) AS total_recharges,
       COALESCE(SUM(r.amount), 0) AS total_amount,
       MAX(r.recharge_date) AS last_recharge_date
FROM subscribers s
JOIN plans p ON s.plan_id = p.plan_id
LEFT JOIN recharge_history r ON s.subscriber_id = r.subscriber_id
WHERE p.plan_type = 'PREPAID'
GROUP BY s.subscriber_id, s.subscriber_name;

SELECT * FROM vw_recharge_summary
ORDER BY subscriber_id;

-- Observed before Task 02: Arun - 2 recharges, total 250.00;
-- Priya - 2 recharges, total 350.00.
-- Base-table access must be restricted separately to enforce privacy.
