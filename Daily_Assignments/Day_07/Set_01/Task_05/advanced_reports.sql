-- DAY 07 Set 01 - Logistics Shipment Analysis
-- Name: Vishrudh N
-- Batch: 9

USE logistics_db;

-- TASK 01: Joins

-- 1. Shipments delayed by more than two days
SELECT s.shipment_id, c.carrier_name,
DATEDIFF(d.delivery_date, s.expected_delivery) AS delay_days
FROM shipments s
INNER JOIN carriers c ON s.carrier_id = c.carrier_id
INNER JOIN delivery_events d ON s.shipment_id = d.shipment_id
WHERE DATEDIFF(d.delivery_date, s.expected_delivery) > 2;

-- 2. Hubs with no outbound shipments
SELECT h.hub_id, h.hub_name
FROM hubs h
LEFT JOIN shipments s ON h.hub_id = s.origin_hub_id
WHERE s.shipment_id IS NULL;

-- 3. Employees and their supervisors
SELECT e.employee_name, s.employee_name AS supervisor_name
FROM employees e
LEFT JOIN employees s ON e.supervisor_id = s.employee_id;

-- 4. Shipments with customer names and shipping costs
SELECT s.shipment_id, c.first_name, c.last_name, s.shipping_cost
FROM shipments s
INNER JOIN customers c ON s.customer_id = c.customer_id;

-- 5. Origin and destination hub names
SELECT s.shipment_id, h1.hub_name AS origin_hub,
h2.hub_name AS destination_hub
FROM shipments s
INNER JOIN hubs h1 ON s.origin_hub_id = h1.hub_id
INNER JOIN hubs h2 ON s.destination_hub_id = h2.hub_id;

-- 6. Customers without shipments
SELECT c.customer_id, c.first_name, c.last_name
FROM customers c
LEFT JOIN shipments s ON c.customer_id = s.customer_id
WHERE s.shipment_id IS NULL;

-- 7. All carriers with their shipments
SELECT c.carrier_name, s.shipment_id
FROM shipments s
RIGHT JOIN carriers c ON s.carrier_id = c.carrier_id;

-- 8. All hubs with incoming shipments
SELECT h.hub_name, s.shipment_id
FROM shipments s
RIGHT JOIN hubs h ON s.destination_hub_id = h.hub_id;

-- 9. Shipments with delivery dates and status
SELECT s.shipment_id, s.expected_delivery, d.delivery_date, d.status
FROM shipments s
INNER JOIN delivery_events d ON s.shipment_id = d.shipment_id;

-- 10. Employees working under the same supervisor
SELECT e1.employee_name AS employee1, e2.employee_name AS employee2
FROM employees e1
INNER JOIN employees e2 ON e1.supervisor_id = e2.supervisor_id
WHERE e1.employee_id < e2.employee_id;

-- TASK 02: IN, EXISTS, ANY and ALL

-- 1. Customers who have shipments (IN)
SELECT customer_id, first_name, last_name
FROM customers
WHERE customer_id IN
(SELECT customer_id FROM shipments);

-- 2. Customers who shipped to every hub (NOT EXISTS)
SELECT c.customer_id, c.first_name, c.last_name
FROM customers c
WHERE NOT EXISTS
(
    SELECT h.hub_id
    FROM hubs h
    WHERE NOT EXISTS
    (
        SELECT s.shipment_id
        FROM shipments s
        WHERE s.customer_id = c.customer_id
        AND s.destination_hub_id = h.hub_id
    )
);

-- 3. Shipments costing more than at least one shipment from hub 1 (ANY)
SELECT shipment_id, shipping_cost
FROM shipments
WHERE shipping_cost > ANY
(
    SELECT shipping_cost
    FROM shipments
    WHERE origin_hub_id = 1
);

-- 4. Carriers whose average delay is above the overall average (ALL)
SELECT c.carrier_name,
AVG(DATEDIFF(d.delivery_date, s.expected_delivery)) AS avg_delay
FROM carriers c, shipments s, delivery_events d
WHERE c.carrier_id = s.carrier_id
AND s.shipment_id = d.shipment_id
GROUP BY c.carrier_name
HAVING avg_delay > ALL
(
    SELECT AVG(DATEDIFF(d.delivery_date, s.expected_delivery))
    FROM shipments s, delivery_events d
    WHERE s.shipment_id = d.shipment_id
);

-- TASK 03: Rewrite subqueries as joins

-- 1. Customers with shipments using IN
SELECT customer_id, first_name, last_name
FROM customers
WHERE customer_id IN
(SELECT customer_id FROM shipments);

-- 2. Customers with shipments using INNER JOIN
SELECT DISTINCT c.customer_id, c.first_name, c.last_name
FROM customers c
INNER JOIN shipments s ON c.customer_id = s.customer_id;

-- 3. Customers without shipments using NOT EXISTS
SELECT c.customer_id, c.first_name, c.last_name
FROM customers c
WHERE NOT EXISTS
(
    SELECT s.shipment_id
    FROM shipments s
    WHERE s.customer_id = c.customer_id
);

-- 4. Customers without shipments using LEFT JOIN
SELECT c.customer_id, c.first_name, c.last_name
FROM customers c
LEFT JOIN shipments s ON c.customer_id = s.customer_id
WHERE s.shipment_id IS NULL;

-- TASK 04: Nested subquery

-- 1. Second-highest distinct shipping cost per origin hub
SELECT h.hub_name,
(
    SELECT MAX(s.shipping_cost)
    FROM shipments s
    WHERE s.origin_hub_id = h.hub_id
    AND s.shipping_cost <
    (
        SELECT MAX(s2.shipping_cost)
        FROM shipments s2
        WHERE s2.origin_hub_id = h.hub_id
    )
) AS second_highest_cost
FROM hubs h;
