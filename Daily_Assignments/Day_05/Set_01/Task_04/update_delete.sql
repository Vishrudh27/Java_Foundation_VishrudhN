-- DAY 05 Set 01 Task 04
-- Name: Vishrudh N
-- Batch: 9

USE retail_inventory;

-- Correct the supplier phone number
-- Before update
SELECT * FROM suppliers WHERE supplier_id = 1;

UPDATE suppliers
SET supplier_phone = '9876543210'
WHERE supplier_id = 1;

-- After update
SELECT * FROM suppliers WHERE supplier_id = 1;

-- Remove discontinued product P110
-- Before delete
SELECT * FROM products WHERE sku = 'P110';
SELECT * FROM inventory WHERE sku = 'P110';

-- Delete child records first because of ON DELETE RESTRICT
DELETE FROM inventory WHERE sku = 'P110';
DELETE FROM products WHERE sku = 'P110';

-- After delete
SELECT * FROM products WHERE sku = 'P110';
SELECT * FROM inventory WHERE sku = 'P110';

-- Verify remaining records
SELECT COUNT(*) AS total_products FROM products;
SELECT COUNT(*) AS total_inventory FROM inventory;
