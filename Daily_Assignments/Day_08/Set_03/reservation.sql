-- DAY 08 Set 03 Task 01
-- Name: Vishrudh N
-- Batch: 9
USE retail_inventory_reservation;
DROP PROCEDURE IF EXISTS reserve_stock;
DELIMITER //
CREATE PROCEDURE reserve_stock(IN p_customer_id INT, IN p_product_id INT, IN p_quantity INT, IN p_payment_status VARCHAR(10))
BEGIN
    DECLARE available_stock INT;
    DECLARE product_price DECIMAL(10,2);
    DECLARE new_order_id INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    START TRANSACTION;
    SELECT stock, price INTO available_stock, product_price
    FROM products WHERE product_id = p_product_id FOR UPDATE;
    IF available_stock IS NULL OR p_quantity IS NULL OR p_quantity <= 0 OR available_stock < p_quantity THEN
        ROLLBACK;
        SELECT 'Invalid quantity or insufficient stock' AS message;
    ELSE
        UPDATE products SET stock = stock - p_quantity WHERE product_id = p_product_id;
        INSERT INTO orders(customer_id, order_date, payment_status)
        VALUES(p_customer_id, CURDATE(), 'Pending');
        SET new_order_id = LAST_INSERT_ID();
        INSERT INTO order_lines(order_id, product_id, quantity, unit_price)
        VALUES(new_order_id, p_product_id, p_quantity, product_price);
        IF p_payment_status = 'Paid' THEN
            UPDATE orders SET payment_status = 'Paid' WHERE order_id = new_order_id;
            COMMIT;
            SELECT 'Order successful' AS message;
        ELSE
            ROLLBACK;
            SELECT 'Payment failed - stock restored' AS message;
        END IF;
    END IF;
END //
DELIMITER ;
-- Run the following tests once on the fresh sample database only.
-- CALL reserve_stock(1, 1, 5, 'Paid');
-- CALL reserve_stock(1, 1, 100, 'Paid');
-- CALL reserve_stock(1, 1, 10, 'Failed');
SELECT o.order_id, p.product_name, ol.quantity, p.stock AS remaining_stock, o.payment_status
FROM orders o JOIN order_lines ol ON o.order_id = ol.order_id
JOIN products p ON ol.product_id = p.product_id WHERE o.order_id = 31;
SELECT product_name, stock,
 (SELECT COUNT(*) FROM orders) AS total_orders,
 (SELECT COUNT(*) FROM order_lines) AS total_order_lines
FROM products WHERE product_id = 1;
