-- DAY 09 Set 02 Task 03
-- Name: Vishrudh N
-- Batch: 9

USE insurance_premium_processing;

-- Function created first because renewal depends on it.
DROP FUNCTION IF EXISTS fn_premium_with_no_claim_discount;
DELIMITER $$
CREATE FUNCTION fn_premium_with_no_claim_discount(p_policy_id INT)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE v_premium DECIMAL(10,2);
    DECLARE v_claim_count INT;
    SELECT base_premium INTO v_premium FROM policies WHERE policy_id = p_policy_id;
    SELECT COUNT(*) INTO v_claim_count
    FROM claims c JOIN policies p ON c.policy_id = p.policy_id
    WHERE p.policy_id = p_policy_id
    AND c.claim_date >= p.term_start AND c.claim_date < p.renewal_date;
    IF v_claim_count = 0 THEN
        RETURN v_premium * 0.90;
    ELSE
        RETURN v_premium;
    END IF;
END $$
DELIMITER ;

SELECT fn_premium_with_no_claim_discount(1) AS discounted_premium;
SELECT fn_premium_with_no_claim_discount(3) AS discounted_premium;
SELECT p.policy_id, c.customer_name, p.policy_type, p.base_premium,
       fn_premium_with_no_claim_discount(p.policy_id) AS final_premium,
       p.base_premium - fn_premium_with_no_claim_discount(p.policy_id) AS discount_amount
FROM policies p JOIN customers c ON p.customer_id = c.customer_id
WHERE p.status = 'ACTIVE' ORDER BY p.policy_id;

-- DAY 09 Set 02 Task 02
-- Name: Vishrudh N
-- Batch: 9

DROP PROCEDURE IF EXISTS sp_renew_policy;
DELIMITER $$
CREATE PROCEDURE sp_renew_policy(IN p_policy_id INT)
BEGIN
    DECLARE v_status VARCHAR(20);
    DECLARE v_old_premium DECIMAL(10,2);
    DECLARE v_new_premium DECIMAL(10,2);
    DECLARE v_renewal_date DATE;
    DECLARE v_pending_claims INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    START TRANSACTION;
    SELECT status, premium, renewal_date
    INTO v_status, v_old_premium, v_renewal_date
    FROM policies WHERE policy_id = p_policy_id FOR UPDATE;
    IF v_status IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Policy not found';
    END IF;
    IF v_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Policy is not active';
    END IF;
    SELECT COUNT(*) INTO v_pending_claims FROM claims
    WHERE policy_id = p_policy_id AND status = 'PENDING';
    IF v_pending_claims > 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Policy has pending claims';
    END IF;
    SET v_new_premium = fn_premium_with_no_claim_discount(p_policy_id);
    UPDATE policies SET premium = v_new_premium, term_start = v_renewal_date,
        renewal_date = DATE_ADD(v_renewal_date, INTERVAL 1 YEAR)
    WHERE policy_id = p_policy_id;
    INSERT INTO policy_audit
    (policy_id, action_type, old_status, new_status, old_premium, new_premium)
    VALUES (p_policy_id, 'RENEWAL', v_status, 'ACTIVE', v_old_premium, v_new_premium);
    COMMIT;
END $$
DELIMITER ;

-- Run successful renewal only once on original test data.
-- CALL sp_renew_policy(1);
-- Expected business errors; run separately.
-- CALL sp_renew_policy(2);
-- CALL sp_renew_policy(10);
SELECT p.policy_id, c.customer_name, a.old_premium, a.new_premium,
       p.term_start, p.renewal_date, p.status, a.action_type
FROM policies p JOIN customers c ON p.customer_id = c.customer_id
JOIN policy_audit a ON p.policy_id = a.policy_id
WHERE p.policy_id = 1 AND a.action_type = 'RENEWAL';
SELECT policy_id, premium, renewal_date, status,
       (SELECT COUNT(*) FROM policy_audit WHERE action_type = 'RENEWAL') AS renewal_audit_count
FROM policies WHERE policy_id IN (1,2,10) ORDER BY policy_id;

-- DAY 09 Set 02 Task 05
-- Name: Vishrudh N
-- Batch: 9

DROP PROCEDURE IF EXISTS sp_process_policies_count;
DELIMITER $$
CREATE PROCEDURE sp_process_policies_count(INOUT p_processed_count INT)
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_policy_id INT;
    DECLARE v_premium DECIMAL(10,2);
    DECLARE v_count INT DEFAULT 0;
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
        SET v_count = v_count + 1;
    END LOOP;
    CLOSE policy_cursor;
    COMMIT;
    SET p_processed_count = p_processed_count + v_count;
END $$
DELIMITER ;

-- Test-only reset: preserves renewal audit records. Do not use on live data.
-- START TRANSACTION;
-- UPDATE policies SET status = 'ACTIVE' WHERE policy_id IN (4,5,6,13);
-- DELETE FROM policy_audit WHERE action_type = 'LAPSE' AND policy_id IN (4,5,6,13);
-- COMMIT;
-- Run these tests together after resetting the sample policies.
-- SET @processed_count = 10;
-- SELECT @processed_count AS initial_count;
-- CALL sp_process_policies_count(@processed_count);
-- SELECT @processed_count AS final_count;
-- SELECT 10 AS initial_count, @processed_count - 10 AS policies_processed,
--        @processed_count AS final_count,
--        (SELECT COUNT(*) FROM policy_audit WHERE action_type = 'LAPSE') AS lapse_audit_count;
-- Observed: 10, 4, 14, 4.
