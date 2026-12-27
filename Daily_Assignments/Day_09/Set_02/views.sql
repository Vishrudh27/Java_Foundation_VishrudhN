-- DAY 09 Set 02 Task 01
-- Name: Vishrudh N
-- Batch: 9

USE insurance_premium_processing;

CREATE OR REPLACE VIEW vw_policy_due AS
SELECT p.policy_id, c.customer_id, c.customer_name,
       p.policy_type, p.premium, p.renewal_date,
       DATEDIFF(p.renewal_date, CURDATE()) AS days_until_due,
       p.status
FROM policies p JOIN customers c ON p.customer_id = c.customer_id
WHERE p.status = 'ACTIVE'
AND p.renewal_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY);

SELECT * FROM vw_policy_due ORDER BY days_until_due;
