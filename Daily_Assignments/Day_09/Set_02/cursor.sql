-- DAY 09 Set 02 Task 04
-- Name: Vishrudh N
-- Batch: 9

USE insurance_premium_processing;

SELECT p.policy_id, p.policy_type, p.premium, pp.due_date,
       pp.status AS payment_status, p.status AS policy_status
FROM policies p JOIN premium_payments pp ON p.policy_id = pp.policy_id
WHERE p.status = 'ACTIVE' AND pp.status = 'UNPAID' AND pp.due_date < CURDATE();

DROP PROCEDURE IF EXISTS sp_process_lapsed_policies;
DELIMITER $$
CREATE PROCEDURE sp_process_lapsed_policies()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_policy_id INT;
    DECLARE v_premium DECIMAL(10,2);
    DECLARE policy_cursor CURSOR FOR
        SELECT p.policy_id, p.premium FROM policies p WHERE p.status = 'ACTIVE'
AND EXISTS (SELECT 1 FROM premium_payments pp
            WHERE pp.policy_id = p.policy_id AND pp.status = 'UNPAID'
            AND pp.due_date < CURDATE());
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    START TRANSACTION;
    OPEN policy_cursor;
    read_loop: LOOP
        FETCH policy_cursor INTO v_policy_id, v_premium;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;
        UPDATE policies SET status = 'LAPSED' WHERE policy_id = v_policy_id;
        INSERT INTO policy_audit
        (policy_id, action_type, old_status, new_status, old_premium, new_premium)
        VALUES (v_policy_id, 'LAPSE', 'ACTIVE', 'LAPSED', v_premium, v_premium);
    END LOOP;
    CLOSE policy_cursor;
    COMMIT;
END $$
DELIMITER ;

-- CALL sp_process_lapsed_policies();
SELECT p.policy_id, a.old_status, p.status AS current_status,
       a.old_premium, a.new_premium, a.action_type
FROM policies p JOIN policy_audit a ON p.policy_id = a.policy_id
WHERE a.action_type = 'LAPSE' ORDER BY p.policy_id;

-- Test-only reset: preserves renewal audit records. Do not use on live data.
-- START TRANSACTION;
-- UPDATE policies SET status = 'ACTIVE' WHERE policy_id IN (4,5,6,13);
-- DELETE FROM policy_audit WHERE action_type = 'LAPSE' AND policy_id IN (4,5,6,13);
-- COMMIT;

-- Set-based alternative: uncomment and execute in the same session after reset.
-- If either DML statement fails, ROLLBACK instead of COMMIT.
-- START TRANSACTION;
-- INSERT INTO policy_audit
-- (policy_id, action_type, old_status, new_status, old_premium, new_premium)
-- SELECT p.policy_id, 'LAPSE', p.status, 'LAPSED', p.premium, p.premium
-- FROM policies p WHERE p.status = 'ACTIVE'
-- AND EXISTS (SELECT 1 FROM premium_payments pp
--             WHERE pp.policy_id = p.policy_id AND pp.status = 'UNPAID'
--             AND pp.due_date < CURDATE());
-- UPDATE policies p SET p.status = 'LAPSED' WHERE p.status = 'ACTIVE'
-- AND EXISTS (SELECT 1 FROM premium_payments pp
--             WHERE pp.policy_id = p.policy_id AND pp.status = 'UNPAID'
--             AND pp.due_date < CURDATE());
-- COMMIT;

SELECT p.policy_id, a.old_status, p.status AS current_status,
       a.old_premium, a.new_premium, a.action_type
FROM policies p JOIN policy_audit a ON p.policy_id = a.policy_id
WHERE a.action_type = 'LAPSE' ORDER BY p.policy_id;
