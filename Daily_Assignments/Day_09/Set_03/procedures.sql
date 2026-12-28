-- DAY 09 Set 03 Task 02
-- Name: Vishrudh N
-- Batch: 9
-- Telecom Low-Balance Follow-up
-- Run after the setup and views.sql.

USE telecom_low_balance;

-- I used a transaction to update the balance and recharge history together.
-- DROP removes only the old routine definition, not table records.
DROP PROCEDURE IF EXISTS sp_recharge;

DELIMITER $$
CREATE PROCEDURE sp_recharge(
    IN p_subscriber_id INT,
    IN p_plan_id INT,
    IN p_amount DECIMAL(10,2),
    OUT p_new_balance DECIMAL(10,2)
)
BEGIN
    DECLARE v_balance DECIMAL(10,2);
    DECLARE v_plan_type VARCHAR(20);
    DECLARE v_plan_status VARCHAR(20);
    DECLARE v_current_plan_type VARCHAR(20);
    DECLARE v_validity_days INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    SET p_new_balance = NULL;
    START TRANSACTION;

    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid recharge amount';
    END IF;

    SELECT s.balance, p.plan_type
    INTO v_balance, v_current_plan_type
    FROM subscribers s
    JOIN plans p ON s.plan_id = p.plan_id
    WHERE s.subscriber_id = p_subscriber_id
    FOR UPDATE;

    IF v_balance IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Subscriber not found';
    END IF;

    IF v_current_plan_type <> 'PREPAID' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Subscriber is not prepaid';
    END IF;

    SELECT plan_type, status, validity_days
    INTO v_plan_type, v_plan_status, v_validity_days
    FROM plans
    WHERE plan_id = p_plan_id
    FOR SHARE;

    IF v_plan_type IS NULL
       OR v_plan_type <> 'PREPAID'
       OR v_plan_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid recharge plan';
    END IF;

    UPDATE subscribers
    SET balance = balance + p_amount,
        plan_id = p_plan_id,
        validity_date = DATE_ADD(GREATEST(validity_date, CURDATE()),
                                INTERVAL v_validity_days DAY)
    WHERE subscriber_id = p_subscriber_id;

    INSERT INTO recharge_history (subscriber_id, plan_id, amount)
    VALUES (p_subscriber_id, p_plan_id, p_amount);

    SELECT balance INTO p_new_balance
    FROM subscribers
    WHERE subscriber_id = p_subscriber_id;

    COMMIT;
END $$
DELIMITER ;

-- Successful test: run only once on fresh sample data.
-- CALL sp_recharge(1, 1, 200, @new_balance);
-- SELECT @new_balance AS new_balance;
-- Observed: 300.00 (100 + 200), recharge ID 31, validity 2027-01-24.
-- returned_balance is available only in the session with a successful CALL.

SELECT s.subscriber_id, s.subscriber_name, p.plan_name,
       r.amount AS recharge_amount,
       s.balance AS current_balance,
       @new_balance AS returned_balance,
       s.validity_date, r.recharge_id
FROM subscribers s
JOIN plans p ON s.plan_id = p.plan_id
JOIN recharge_history r ON s.subscriber_id = r.subscriber_id
WHERE s.subscriber_id = 1
ORDER BY r.recharge_id DESC
LIMIT 1;

-- DAY 09 Set 03 Task 03
-- Name: Vishrudh N
-- Batch: 9

-- I used DATEDIFF to calculate validity and GREATEST to avoid negative days.
DROP FUNCTION IF EXISTS fn_validity_days_left;

DELIMITER $$
CREATE FUNCTION fn_validity_days_left(p_validity_date DATE)
RETURNS INT
NOT DETERMINISTIC
NO SQL
BEGIN
    RETURN GREATEST(DATEDIFF(p_validity_date, CURDATE()), 0);
END $$
DELIMITER ;

SELECT fn_validity_days_left('2027-01-24') AS validity_days_left;

SELECT subscriber_id, subscriber_name, plan_name, balance,
       validity_date,
       fn_validity_days_left(validity_date) AS validity_days_left
FROM vw_prepaid_subscribers
ORDER BY subscriber_id;

-- Observed 28 days for Arun on 27 December 2026.
-- Results change with the current date.

-- DAY 09 Set 03 Task 05
-- Name: Vishrudh N
-- Batch: 9

-- I reused sp_recharge to test SIGNAL and the SQLEXCEPTION handler.
-- Run each failing test separately if needed.
-- CALL sp_recharge(1, 1, -100, @new_balance);
-- Observed: Error 1644 - Invalid recharge amount.
-- CALL sp_recharge(1, 999, 200, @new_balance);
-- Observed: Error 1644 - Invalid recharge plan.

SELECT subscriber_id, subscriber_name, balance, validity_date,
       (SELECT COUNT(*) FROM recharge_history) AS total_recharges
FROM subscribers
WHERE subscriber_id = 1;

-- Observed after both errors: balance 300.00, validity 2027-01-24,
-- total recharge records 31.
-- Both errors occurred before changes, so they verify rejection
-- but do not independently prove rollback after a partial update.
