-- DAY 06 Set 01
-- Name: Vishrudh N
-- Batch: 9
USE retail_sales;
START TRANSACTION;
INSERT INTO customers (customer_id, first_name, last_name, city) VALUES
(1,'Arun','Kumar','Coimbatore'),(2,'Priya','Ravi','Chennai'),
(3,'Karthik','Raj','Madurai'),(4,'Divya','Shree','Coimbatore'),
(5,'Ravi','Kumar','Chennai'),(6,'Meena','Devi','Salem');

INSERT INTO products (product_id, product_name, category, price) VALUES
(1,'Laptop','Electronics',45000),(2,'Mouse','Electronics',500),
(3,'Keyboard','Electronics',1200),(4,'Chair','Furniture',3500),
(5,'Desk','Furniture',6000),(6,'Notebook','Stationery',100),
(7,'Pen','Stationery',20),(8,'Bottle','Accessories',300);

INSERT INTO orders (order_id, customer_id, order_date, delivery_date) VALUES
(1,1,'2026-10-05','2026-10-08'),(2,2,'2026-10-05','2026-10-09'),
(3,1,'2026-10-20','2026-10-23'),(4,3,'2026-11-02','2026-11-05'),
(5,1,'2026-11-10','2026-11-13'),(6,4,'2026-11-10','2026-11-14'),
(7,2,'2026-11-22','2026-11-25'),(8,1,'2026-12-01','2026-12-04'),
(9,5,'2026-12-05','2026-12-09'),(10,3,'2026-12-05','2026-12-08'),
(11,4,'2026-12-15',NULL),(12,2,'2026-12-20',NULL);

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1,1,1,45000),(1,2,2,500),(2,4,2,3500),(2,6,5,100),
(3,3,1,1200),(3,7,10,20),(4,5,1,6000),(4,4,1,3500),
(5,2,3,500),(5,8,2,300),(6,1,1,45000),(6,3,1,1200),
(7,6,10,100),(7,7,20,20),(8,5,1,6000),(8,2,1,500),
(9,4,3,3500),(9,8,1,300),(10,1,1,45000),(10,7,5,20),
(11,3,2,1200),(11,6,4,100),(12,8,3,300),(12,2,1,500);

INSERT INTO payments (order_id, payment_date, amount) VALUES
(1,'2026-10-05',46000),(2,'2026-10-05',7500),
(3,'2026-10-20',1400),(4,'2026-11-02',9500),
(5,'2026-11-10',2100),(6,'2026-11-10',46200),
(7,'2026-11-22',1400),(8,'2026-12-01',6500),
(9,'2026-12-05',10800),(10,'2026-12-05',45100);
COMMIT;
