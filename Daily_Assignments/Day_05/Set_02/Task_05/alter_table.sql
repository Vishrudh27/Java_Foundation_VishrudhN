-- DAY 05 Set 02 Task 05
-- Name: Vishrudh N
-- Batch: 9

USE bank_branch_accounts;

-- Add KYC status
ALTER TABLE customers
ADD COLUMN kyc_status VARCHAR(20) DEFAULT 'Pending';
DESC customers;
SELECT * FROM customers;

-- Rename accounts table
ALTER TABLE accounts RENAME TO bank_accounts;
SHOW TABLES;

-- Check constraints before removal
SHOW CREATE TABLE bank_accounts;

-- Drop account type constraint
ALTER TABLE bank_accounts DROP CHECK chk_account_type;
SHOW CREATE TABLE bank_accounts;
