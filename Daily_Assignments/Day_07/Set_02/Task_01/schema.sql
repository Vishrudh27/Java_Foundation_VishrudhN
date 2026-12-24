-- DAY 07 Set 02 - Database Setup
-- Name: Vishrudh N
-- Batch: 9
CREATE DATABASE IF NOT EXISTS bank_loan;
USE bank_loan;
CREATE TABLE customers (
 customer_id INT PRIMARY KEY,
 first_name VARCHAR(50), last_name VARCHAR(50)
);
CREATE TABLE branches (
 branch_id INT PRIMARY KEY, branch_name VARCHAR(50), city VARCHAR(50)
);
CREATE TABLE loans (
 loan_id INT PRIMARY KEY, customer_id INT NOT NULL, branch_id INT NOT NULL,
 loan_amount DECIMAL(12,2) NOT NULL, loan_date DATE,
 instalment_amount DECIMAL(10,2), overdue_instalments INT DEFAULT 0,
 status VARCHAR(20),
 FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
 FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);
CREATE TABLE repayments (
 repayment_id INT PRIMARY KEY, loan_id INT NOT NULL,
 repayment_date DATE, amount DECIMAL(10,2),
 FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);
CREATE TABLE guarantors (
 guarantor_id INT PRIMARY KEY, loan_id INT NOT NULL, customer_id INT NOT NULL,
 FOREIGN KEY (loan_id) REFERENCES loans(loan_id),
 FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
