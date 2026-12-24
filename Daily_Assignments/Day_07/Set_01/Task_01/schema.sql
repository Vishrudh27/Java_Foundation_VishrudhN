CREATE DATABASE IF NOT EXISTS logistics_db;
USE logistics_db;
CREATE TABLE hubs (hub_id INT PRIMARY KEY, hub_name VARCHAR(50), city VARCHAR(50));
CREATE TABLE carriers (carrier_id INT PRIMARY KEY, carrier_name VARCHAR(50));
CREATE TABLE customers (customer_id INT PRIMARY KEY, first_name VARCHAR(50), last_name VARCHAR(50));
CREATE TABLE employees (employee_id INT PRIMARY KEY, employee_name VARCHAR(50), hub_id INT, supervisor_id INT, FOREIGN KEY (hub_id) REFERENCES hubs(hub_id), FOREIGN KEY (supervisor_id) REFERENCES employees(employee_id));
CREATE TABLE shipments (shipment_id INT PRIMARY KEY, customer_id INT, carrier_id INT, origin_hub_id INT, destination_hub_id INT, shipment_date DATE, expected_delivery DATE, shipping_cost DECIMAL(10,2), FOREIGN KEY (customer_id) REFERENCES customers(customer_id), FOREIGN KEY (carrier_id) REFERENCES carriers(carrier_id), FOREIGN KEY (origin_hub_id) REFERENCES hubs(hub_id), FOREIGN KEY (destination_hub_id) REFERENCES hubs(hub_id));
CREATE TABLE delivery_events (event_id INT PRIMARY KEY, shipment_id INT, delivery_date DATE, status VARCHAR(30), FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id));
