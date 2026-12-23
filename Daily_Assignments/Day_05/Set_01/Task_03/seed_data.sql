-- DAY 05 Set 01 Task 03
-- Name: Vishrudh N
-- Batch: 9

USE retail_inventory;

-- Insert parent records first
INSERT INTO categories (category_id, category_name)
VALUES
    (1, 'Electronics'),
    (2, 'Furniture'),
    (3, 'Clothing'),
    (4, 'Groceries'),
    (5, 'Stationery'),
    (6, 'Sports'),
    (7, 'Appliances'),
    (8, 'Personal Care'),
    (9, 'Toys'),
    (10, 'Kitchenware');

INSERT INTO suppliers (supplier_id, supplier_name, supplier_phone)
VALUES
    (1, 'ABC Traders', '9000000001'),
    (2, 'XYZ Traders', '9000000002'),
    (3, 'Kumar Textiles', '9000000003'),
    (4, 'Sri Foods', '9000000004'),
    (5, 'Classic Stationery', '9000000005'),
    (6, 'Champion Sports', '9000000006'),
    (7, 'Metro Appliances', '9000000007'),
    (8, 'Fresh Care', '9000000008'),
    (9, 'Happy Toys', '9000000009'),
    (10, 'Home Essentials', '9000000010');

INSERT INTO warehouses (warehouse_id, warehouse_name)
VALUES
    (1, 'Coimbatore'),
    (2, 'Chennai'),
    (3, 'Madurai'),
    (4, 'Salem'),
    (5, 'Erode'),
    (6, 'Tiruppur'),
    (7, 'Trichy'),
    (8, 'Hosur'),
    (9, 'Karur'),
    (10, 'Thanjavur');

-- Insert products and their stock details
INSERT INTO products (sku, product_name, category_id, supplier_id)
VALUES
    ('P101', 'Laptop', 1, 1),
    ('P102', 'Office Chair', 2, 2),
    ('P103', 'Cotton Shirt', 3, 3),
    ('P104', 'Rice Bag', 4, 4),
    ('P105', 'Notebook', 5, 5),
    ('P106', 'Cricket Bat', 6, 6),
    ('P107', 'Mixer Grinder', 7, 7),
    ('P108', 'Shampoo', 8, 8),
    ('P109', 'Toy Car', 9, 9),
    ('P110', 'Water Bottle', 10, 10);

INSERT INTO inventory (sku, warehouse_id, quantity, reorder_level)
VALUES
    ('P101', 1, 20, 10),
    ('P101', 2, 12, 5),
    ('P102', 2, 25, 10),
    ('P102', 3, 15, 5),
    ('P103', 3, 30, 10),
    ('P103', 4, 18, 5),
    ('P104', 4, 35, 10),
    ('P104', 5, 21, 5),
    ('P105', 5, 40, 10),
    ('P105', 6, 24, 5),
    ('P106', 6, 45, 10),
    ('P106', 7, 27, 5),
    ('P107', 7, 50, 10),
    ('P107', 8, 30, 5),
    ('P108', 8, 55, 10),
    ('P108', 9, 33, 5),
    ('P109', 9, 60, 10),
    ('P109', 10, 36, 5),
    ('P110', 10, 65, 10),
    ('P110', 1, 39, 5);

-- Verify inserted records
SELECT * FROM categories;
SELECT * FROM suppliers;
SELECT * FROM warehouses;
SELECT * FROM products;
SELECT * FROM inventory;

-- Verify row counts
SELECT COUNT(*) AS total_categories FROM categories;
SELECT COUNT(*) AS total_suppliers FROM suppliers;
SELECT COUNT(*) AS total_warehouses FROM warehouses;
SELECT COUNT(*) AS total_products FROM products;
SELECT COUNT(*) AS total_inventory FROM inventory;

SELECT 'categories' AS table_name, COUNT(*) AS total_records FROM categories
UNION ALL
SELECT 'suppliers', COUNT(*) FROM suppliers
UNION ALL
SELECT 'warehouses', COUNT(*) FROM warehouses
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'inventory', COUNT(*) FROM inventory;