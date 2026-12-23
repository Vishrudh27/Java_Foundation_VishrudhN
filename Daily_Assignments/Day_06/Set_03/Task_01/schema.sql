CREATE DATABASE IF NOT EXISTS telecom_billing;
USE telecom_billing;

CREATE TABLE plans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(50),
    monthly_charge DECIMAL(10,2),
    data_limit DECIMAL(10,2)
);

CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone_number VARCHAR(15),
    circle VARCHAR(50),
    plan_id INT,
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
);

CREATE TABLE call_records (
    record_id INT PRIMARY KEY,
    subscriber_id INT,
    usage_date DATE,
    call_minutes INT,
    data_used DECIMAL(10,2),
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);

CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY,
    invoice_number VARCHAR(20) UNIQUE,
    subscriber_id INT,
    invoice_date DATE,
    due_date DATE,
    amount DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);
