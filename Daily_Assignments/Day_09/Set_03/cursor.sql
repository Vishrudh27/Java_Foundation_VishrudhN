-- DAY 09 Set 03 Task 04
-- Name: Vishrudh N
-- Batch: 9
-- Telecom Low-Balance Follow-up
-- Run after the setup and views.sql.

USE telecom_low_balance;

SELECT subscriber_id, subscriber_name, balance
FROM vw_prepaid_subscribers
WHERE balance < 50
ORDER BY subscriber_id;

-- I used a cursor to process each eligible prepaid subscriber.
DROP PROCEDURE IF EXISTS sp_low_balance_notification;

DELIMITER $$
CREATE PROCEDURE sp_low_balance_notification()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_subscriber_id INT;

    DECLARE subscriber_cursor CURSOR FOR
        SELECT s.subscriber_id
        FROM vw_prepaid_subscribers s
        WHERE s.balance < 50 AND NOT EXISTS (
            SELECT 1 FROM notifications n
            WHERE n.subscriber_id = s.subscriber_id
            AND n.notification_date = CURDATE()
        );

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
    OPEN subscriber_cursor;

    read_loop: LOOP
        FETCH subscriber_cursor INTO v_subscriber_id;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        INSERT INTO notifications (subscriber_id, notification_date, message)
        VALUES (v_subscriber_id, CURDATE(),
                'Low balance. Please recharge your account.');
    END LOOP;

    CLOSE subscriber_cursor;
    COMMIT;
END $$
DELIMITER ;

-- Timing tests: intentionally commented out.
-- Uncomment and execute each test block separately in the same connection.
-- Use only the training database, with autocommit enabled and no open transaction.
-- Confirm that the eligible IDs still match the low-balance SELECT above.

-- 1. Corrected reset before cursor timing (all seven test subscribers).
-- DELETE FROM notifications
-- WHERE notification_date = CURDATE()
-- AND subscriber_id IN (2, 3, 4, 6, 11, 13, 18)
-- AND message = 'Low balance. Please recharge your account.';

-- SET @cursor_start = NOW(6);
-- CALL sp_low_balance_notification();
-- SET @cursor_end = NOW(6);
-- SET @cursor_time = TIMESTAMPDIFF(MICROSECOND, @cursor_start, @cursor_end) / 1000;
-- SELECT @cursor_time AS cursor_time_ms,
--        COUNT(*) AS notifications_created
-- FROM notifications WHERE notification_date = CURDATE();

-- Verify cursor output before resetting for the next test.
SELECT n.subscriber_id, s.subscriber_name, s.balance,
       n.notification_date, n.message
FROM notifications n
JOIN subscribers s ON n.subscriber_id = s.subscriber_id
WHERE n.notification_date = CURDATE()
ORDER BY n.subscriber_id;

-- 2. Reset the same seven test subscribers before the set-based timing.
-- DELETE FROM notifications
-- WHERE notification_date = CURDATE()
-- AND subscriber_id IN (2, 3, 4, 6, 11, 13, 18)
-- AND message = 'Low balance. Please recharge your account.';

-- I used one INSERT SELECT rather than inserting each row separately.
-- SET @set_start = NOW(6);
-- START TRANSACTION;
-- INSERT INTO notifications (subscriber_id, notification_date, message)
-- SELECT s.subscriber_id, CURDATE(),
--        'Low balance. Please recharge your account.'
-- FROM vw_prepaid_subscribers s
-- WHERE s.balance < 50 AND NOT EXISTS (
--     SELECT 1 FROM notifications n
--     WHERE n.subscriber_id = s.subscriber_id
--     AND n.notification_date = CURDATE()
-- );
-- COMMIT;
-- SET @set_end = NOW(6);
-- SET @set_time = TIMESTAMPDIFF(MICROSECOND, @set_start, @set_end) / 1000;
-- If the insert fails, execute ROLLBACK instead of COMMIT.

-- Verify set-based output.
SELECT n.subscriber_id, s.subscriber_name, s.balance,
       n.notification_date, n.message
FROM notifications n
JOIN subscribers s ON n.subscriber_id = s.subscriber_id
WHERE n.notification_date = CURDATE()
ORDER BY n.subscriber_id;

-- 3. Compare the measured times after running both tests.
-- SELECT ROUND(@cursor_time, 3) AS cursor_time_ms,
--        ROUND(@set_time, 3) AS set_based_time_ms,
--        ROUND(@cursor_time - @set_time, 3) AS time_difference_ms,
--        COUNT(*) AS notifications_created
-- FROM notifications WHERE notification_date = CURDATE();

-- Observed: cursor 31.196 ms, set-based 59.403 ms,
-- difference -28.207 ms, seven displayed rows in both outputs.
-- The original reset omitted subscriber 18; the corrected test is not retested.
-- COUNT(*) measures today's stored rows, not the number newly inserted.
