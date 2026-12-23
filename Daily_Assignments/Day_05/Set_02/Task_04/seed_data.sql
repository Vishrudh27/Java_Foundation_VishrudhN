-- DAY 05 Set 02 Task 04
-- Name: Vishrudh N
-- Batch: 9
USE bank_branch_accounts;
INSERT INTO branches (branch_name) VALUES ('Gandhipuram'), ('T Nagar'), ('Anna Nagar');
INSERT INTO customers (customer_name,address) VALUES ('Arun','Coimbatore'),('Priya','Chennai'),('Karthik','Madurai'),('Ravi','Salem'),('Divya','Coimbatore');
INSERT INTO relationship_managers (manager_name,branch_id) VALUES ('Kumar',1),('Suresh',2),('Rajesh',3);
INSERT INTO accounts (account_number,customer_id,manager_id,account_type,balance,opened_date) VALUES
('ACC101',1,1,'Savings',25000,'2026-07-10'),
('ACC102',1,1,'Current',50000,'2026-08-15'),
('ACC103',2,2,'Savings',35000,'2026-09-20'),
('ACC104',3,3,'Savings',15000,'2026-07-25'),
('ACC105',4,1,'Current',75000,'2026-08-12'),
('ACC106',5,2,'Savings',45000,'2026-09-05'),
('ACC107',2,2,'Current',10000,'2026-06-15'),
('ACC108',3,3,'Savings',60000,'2026-10-10'),
('ACC109',4,1,'Savings',8000,'2026-11-20'),
('ACC110',5,2,'Current',12000,'2026-12-01');
SELECT * FROM accounts;
