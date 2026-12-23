-- DAY 05 Set 02 Task 04
-- Name: Vishrudh N
-- Batch: 9
USE bank_branch_accounts;
-- Update
SELECT * FROM accounts WHERE account_number = 'ACC101';
UPDATE accounts SET balance = 30000 WHERE account_number = 'ACC101';
SELECT * FROM accounts WHERE account_number = 'ACC101';
-- Delete
DELETE FROM accounts WHERE account_number = 'ACC110';
SELECT * FROM accounts;
-- AND
SELECT * FROM accounts WHERE account_type = 'Savings' AND balance > 20000;
-- OR
SELECT * FROM accounts WHERE account_type = 'Current' OR balance > 40000;
-- IN
SELECT * FROM accounts WHERE manager_id IN (1,2);
-- BETWEEN
SELECT * FROM accounts WHERE opened_date BETWEEN '2026-07-01' AND '2026-09-30';
-- LIKE
SELECT * FROM accounts WHERE account_number LIKE 'ACC10%';
-- Combined filtering: last completed quarter as of December 2026
SELECT * FROM accounts
WHERE opened_date BETWEEN '2026-07-01' AND '2026-09-30'
AND balance > 20000
AND (account_type = 'Savings' OR account_type = 'Current')
AND manager_id IN (1,2,3)
AND account_number LIKE 'ACC%';
