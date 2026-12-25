-- DAY 07 Set 03 - Retail Returns and Refunds
-- Name: Vishrudh N | Batch: 9
CREATE DATABASE IF NOT EXISTS retail_returns;
USE retail_returns;
CREATE TABLE customers (customer_id INT PRIMARY KEY, first_name VARCHAR(50), last_name VARCHAR(50));
CREATE TABLE products (product_id INT PRIMARY KEY, product_name VARCHAR(80), price DECIMAL(10,2));
CREATE TABLE stores (store_id INT PRIMARY KEY, store_name VARCHAR(80), region VARCHAR(50));
CREATE TABLE employees (employee_id INT PRIMARY KEY, employee_name VARCHAR(80), store_id INT, manager_id INT NULL, FOREIGN KEY (store_id) REFERENCES stores(store_id), FOREIGN KEY (manager_id) REFERENCES employees(employee_id));
CREATE TABLE sales (sale_id INT PRIMARY KEY, customer_id INT NOT NULL, product_id INT NOT NULL, store_id INT NOT NULL, quantity INT NOT NULL, sale_date DATE, FOREIGN KEY (customer_id) REFERENCES customers(customer_id), FOREIGN KEY (product_id) REFERENCES products(product_id), FOREIGN KEY (store_id) REFERENCES stores(store_id));
CREATE TABLE returns (return_id INT PRIMARY KEY, sale_id INT NOT NULL, quantity INT NOT NULL, return_date DATE, FOREIGN KEY (sale_id) REFERENCES sales(sale_id));
CREATE TABLE refunds (refund_id INT PRIMARY KEY, return_id INT NULL UNIQUE, refund_amount DECIMAL(10,2) NOT NULL, refund_date DATE, FOREIGN KEY (return_id) REFERENCES returns(return_id));
