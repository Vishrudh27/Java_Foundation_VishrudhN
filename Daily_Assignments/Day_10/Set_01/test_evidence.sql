-- DAY 10 Set 01 Task 01
-- Name: Vishrudh N
-- Batch: 9
-- Retail Price Change Audit
-- Run after database setup and triggers.sql.
-- Test UPDATE statements are commented out to preserve existing evidence.
-- To reproduce the original results, use a fresh sample database and
-- execute the test statements separately in task order.

USE retail_price_audit;

-- Valid price update.
-- UPDATE product_price
-- SET selling_price = 600
-- WHERE product_id = 1;

SELECT * FROM price_audit;

-- Verified: audit ID 1, product 1, old price 500.00, new price 600.00.
-- User: root@localhost; time: 2026-12-31 18:02:40.

-- DAY 10 Set 01 Task 02
-- Name: Vishrudh N
-- Batch: 9

-- Invalid price update: execute separately to observe the error.
-- UPDATE product_price
-- SET selling_price = 200
-- WHERE product_id = 1;

-- Verified: Error Code 1644 - Selling price cannot be below cost price.
SELECT * FROM product_price
WHERE product_id = 1;

-- At the time of this test, cost price was 350.00 and selling price
-- remained 600.00. The later Task 03 test changed it to 700.00.

-- DAY 10 Set 01 Task 03
-- Name: Vishrudh N
-- Batch: 9

-- Single-row update.
-- UPDATE product_price
-- SET selling_price = 700
-- WHERE product_id = 1;

SELECT * FROM price_audit;

-- Verified: audit ID 2, product 1, 600.00 to 700.00.

-- Multi-row update.
-- UPDATE product_price
-- SET selling_price = selling_price + 100
-- WHERE product_id IN (2, 3, 4);

SELECT * FROM price_audit;

-- Verified final audit records:
-- audit_id | product_id | old_price | new_price
-- 1        | 1          | 500.00    | 600.00
-- 2        | 1          | 600.00    | 700.00
-- 3        | 2          | 900.00    | 1000.00
-- 4        | 3          | 8000.00   | 8100.00
-- 5        | 4          | 1500.00   | 1600.00
-- MySQL triggers execute once for each affected row.
-- One multi-row UPDATE created three audit records.

-- DAY 10 Set 01 Task 05
-- Name: Vishrudh N
-- Batch: 9

SELECT TRIGGER_NAME,
       EVENT_MANIPULATION,
       EVENT_OBJECT_TABLE,
       ACTION_TIMING
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'retail_price_audit';

-- Verified: trg_price_audit (AFTER UPDATE) and
-- trg_price_validation (BEFORE UPDATE), both on product_price.
