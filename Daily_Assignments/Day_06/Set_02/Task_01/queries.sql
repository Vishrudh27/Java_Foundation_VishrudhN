-- DAY 06 Set 02 Task 01
-- Name: Vishrudh N | Batch: 9
USE insurance_reporting;

-- 1. Policies expiring in the next 30 days
SELECT policy_number, product_name, expiry_date
FROM policies
WHERE expiry_date BETWEEN CURDATE()
AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
AND status = 'Active';

-- 2. Total premium per product
SELECT p.product_name, SUM(pr.amount) AS total_premium
FROM policies p, premiums pr
WHERE p.policy_id = pr.policy_id
GROUP BY p.product_name;

-- 3. Customers with more than one active policy
SELECT customer_id, COUNT(*) AS active_policies
FROM policies
WHERE status = 'Active'
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- 4. Claim ratio per product
SELECT p.product_name,
ROUND(SUM(c.claim_amount) * 100 /
(SELECT SUM(pr.amount)
FROM premiums pr, policies p2
WHERE pr.policy_id = p2.policy_id
AND p2.product_name = p.product_name), 2) AS claim_ratio
FROM policies p
LEFT JOIN claims c ON p.policy_id = c.policy_id
GROUP BY p.product_name;

-- 5. Policies without claims
SELECT p.policy_number, p.product_name
FROM policies p
LEFT JOIN claims c ON p.policy_id = c.policy_id
WHERE c.claim_id IS NULL;

-- 6. Average premium by age band
SELECT CASE
    WHEN YEAR(CURDATE()) - YEAR(c.date_of_birth) < 30
    THEN 'Below 30'
    WHEN YEAR(CURDATE()) - YEAR(c.date_of_birth) < 50
    THEN '30-49'
    ELSE '50 and Above'
END AS age_band,
ROUND(AVG(pr.amount), 2) AS average_premium
FROM customers c, policies p, premiums pr
WHERE c.customer_id = p.customer_id
AND p.policy_id = pr.policy_id
GROUP BY age_band;

-- 7. Monthly new policies
SELECT DATE_FORMAT(start_date, '%Y-%m') AS month,
COUNT(*) AS new_policies
FROM policies
GROUP BY month
ORDER BY month;

-- 8. Top 5 agents by premium
SELECT a.agent_name, SUM(pr.amount) AS total_premium
FROM agents a, policies p, premiums pr
WHERE a.agent_id = p.agent_id
AND p.policy_id = pr.policy_id
GROUP BY a.agent_id, a.agent_name
ORDER BY total_premium DESC
LIMIT 5;
