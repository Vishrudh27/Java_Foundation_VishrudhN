-- DAY 05 Set 01 Task 03
-- Name: Vishrudh N
-- Batch: 9

USE retail_inventory;

-- Test 1: Duplicate primary key
INSERT INTO products
VALUES ('P101', 'Tablet', 1, 1);

-- Test 2: Missing parent record
INSERT INTO products
VALUES ('P111', 'Keyboard', 1, 999);

-- Test 3: Negative quantity
INSERT INTO inventory
VALUES ('P101', 10, -5, 10);

-- Test 4: NULL in mandatory column
INSERT INTO products
VALUES ('P112', NULL, 1, 1);
