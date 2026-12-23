-- DAY 05 Set 01 Task 05
-- Name: Vishrudh N
-- Batch: 9

SHOW DATABASES;

-- Explore database and table metadata
USE information_schema;
SHOW TABLES;
SELECT * FROM TABLES LIMIT 5;

-- Explore user accounts
USE mysql;
SHOW TABLES;
SELECT User, Host FROM user;

-- Explore server performance
USE performance_schema;
SHOW TABLES;
SELECT * FROM threads LIMIT 5;

-- Explore simplified system views
USE sys;
SHOW TABLES;
SELECT * FROM version;

-- Display tables, storage engine and estimated row counts
SELECT TABLE_NAME, ENGINE, TABLE_ROWS
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'retail_inventory';

-- Verify exact row counts
USE retail_inventory;
SELECT 'categories' AS table_name, COUNT(*) AS total_rows FROM categories
UNION ALL
SELECT 'suppliers', COUNT(*) FROM suppliers
UNION ALL
SELECT 'warehouses', COUNT(*) FROM warehouses
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'inventory', COUNT(*) FROM inventory;
