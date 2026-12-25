-- DAY 08 Set 01 Task 01
-- Name: Vishrudh N
-- Batch: 9
-- Database setup

CREATE DATABASE bank_funds_transfer;
USE bank_funds_transfer;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    balance DECIMAL(12,2) NOT NULL,
    status ENUM('Active', 'Inactive', 'Blocked') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CHECK (balance >= 0)
) ENGINE = InnoDB;

CREATE TABLE transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT NOT NULL,
    transaction_type ENUM('Credit', 'Debit', 'Fee') NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    balance_after DECIMAL(12,2) NOT NULL,
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id),
    CHECK (amount > 0)
) ENGINE = InnoDB;

INSERT INTO customers VALUES
(1, 'Arun Kumar'), (2, 'Priya Sharma'), (3, 'Karthik'),
(4, 'Divya'), (5, 'Vijay Kumar'), (6, 'Meena'),
(7, 'Sathish'), (8, 'Ramesh'), (9, 'Kavitha'), (10, 'Suresh');

INSERT INTO accounts VALUES
(101, 1, 10000.00, 'Active'),
(102, 2, 5000.00, 'Active'),
(103, 3, 15000.00, 'Active'),
(104, 4, 8000.00, 'Active'),
(105, 5, 2000.00, 'Active'),
(106, 6, 12000.00, 'Inactive'),
(107, 7, 3000.00, 'Blocked'),
(108, 8, 25000.00, 'Active'),
(109, 9, 7500.00, 'Active'),
(110, 10, 18000.00, 'Active');

INSERT INTO transactions
(account_id, transaction_type, amount, balance_after, transaction_date)
VALUES
(101, 'Credit', 12000, 12000, '2026-12-01 09:00:00'),
(101, 'Debit', 2000, 10000, '2026-12-03 10:00:00'),
(102, 'Credit', 7000, 7000, '2026-12-01 09:00:00'),
(102, 'Debit', 2000, 5000, '2026-12-04 11:00:00'),
(103, 'Credit', 10000, 10000, '2026-12-01 09:00:00'),
(103, 'Credit', 5000, 15000, '2026-12-05 12:00:00'),
(104, 'Credit', 10000, 10000, '2026-12-01 09:00:00'),
(104, 'Debit', 2000, 8000, '2026-12-06 10:00:00'),
(105, 'Credit', 5000, 5000, '2026-12-01 09:00:00'),
(105, 'Debit', 3000, 2000, '2026-12-07 11:00:00'),
(106, 'Credit', 15000, 15000, '2026-12-01 09:00:00'),
(106, 'Debit', 3000, 12000, '2026-12-08 12:00:00'),
(107, 'Credit', 5000, 5000, '2026-12-01 09:00:00'),
(107, 'Debit', 2000, 3000, '2026-12-09 10:00:00'),
(108, 'Credit', 20000, 20000, '2026-12-01 09:00:00'),
(108, 'Credit', 5000, 25000, '2026-12-10 11:00:00'),
(109, 'Credit', 10000, 10000, '2026-12-01 09:00:00'),
(109, 'Debit', 2500, 7500, '2026-12-11 12:00:00'),
(110, 'Credit', 20000, 20000, '2026-12-01 09:00:00'),
(110, 'Debit', 2000, 18000, '2026-12-12 10:00:00');

-- Verification
SHOW TABLES;
SELECT * FROM customers;
SELECT * FROM accounts;
SELECT * FROM transactions;

SELECT table_name, engine
FROM information_schema.tables
WHERE table_schema = 'bank_funds_transfer';

SELECT SUM(balance) AS total_bank_balance FROM accounts;
