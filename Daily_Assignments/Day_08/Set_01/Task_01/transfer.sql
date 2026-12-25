-- DAY 08 Set 01 Task 01
-- Name: Vishrudh N
-- Batch: 9
-- Run once on the original sample dataset, section by section.
USE bank_funds_transfer;
DROP PROCEDURE IF EXISTS transfer_funds;
DELIMITER $$
CREATE PROCEDURE transfer_funds(IN sender INT, IN receiver INT, IN transfer_amount DECIMAL(12,2))
BEGIN
    DECLARE sender_balance DECIMAL(12,2);
    DECLARE sender_status VARCHAR(20);
    DECLARE receiver_status VARCHAR(20);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transaction failed - Rolled back' AS message;
    END;
    START TRANSACTION;
    SELECT balance, status INTO sender_balance, sender_status
    FROM accounts WHERE account_id = sender FOR UPDATE;
    SELECT status INTO receiver_status
    FROM accounts WHERE account_id = receiver FOR UPDATE;
    IF sender_status IS NULL OR receiver_status IS NULL THEN
        ROLLBACK;
        SELECT 'Account does not exist' AS message;
    ELSEIF sender = receiver THEN
        ROLLBACK;
        SELECT 'Sender and receiver cannot be same' AS message;
    ELSEIF transfer_amount IS NULL OR transfer_amount <= 0 THEN
        ROLLBACK;
        SELECT 'Invalid transfer amount' AS message;
    ELSEIF sender_status != 'Active' OR receiver_status != 'Active' THEN
        ROLLBACK;
        SELECT 'Account is not active' AS message;
    ELSEIF sender_balance < transfer_amount THEN
        ROLLBACK;
        SELECT 'Insufficient balance' AS message;
    ELSE
        UPDATE accounts SET balance = balance - transfer_amount WHERE account_id = sender;
        UPDATE accounts SET balance = balance + transfer_amount WHERE account_id = receiver;
        INSERT INTO transactions (account_id, transaction_type, amount, balance_after)
        SELECT account_id, 'Debit', transfer_amount, balance FROM accounts WHERE account_id = sender;
        INSERT INTO transactions (account_id, transaction_type, amount, balance_after)
        SELECT account_id, 'Credit', transfer_amount, balance FROM accounts WHERE account_id = receiver;
        COMMIT;
        SELECT 'Transfer successful' AS message;
    END IF;
END $$
DELIMITER ;
SELECT * FROM accounts WHERE account_id IN (101, 102);
CALL transfer_funds(101, 102, 2000);
SELECT * FROM accounts WHERE account_id IN (101, 102);
CALL transfer_funds(101, 102, 50000);
CALL transfer_funds(106, 102, 1000);
SELECT * FROM accounts WHERE account_id IN (101, 102, 106);
SELECT * FROM transactions ORDER BY transaction_id DESC LIMIT 2;

-- DAY 08 Set 01 Task 02
-- Name: Vishrudh N
-- Batch: 9
SELECT * FROM accounts WHERE account_id IN (101, 102);
START TRANSACTION;
UPDATE accounts SET balance = balance - 1000 WHERE account_id = 101;
SELECT * FROM accounts WHERE account_id IN (101, 102);
-- Execute separately: intentional error 3819. Then execute ROLLBACK manually.
UPDATE accounts SET balance = -1000 WHERE account_id = 102;
ROLLBACK;
SELECT * FROM accounts WHERE account_id IN (101, 102);

-- DAY 08 Set 01 Task 03
-- Name: Vishrudh N
-- Batch: 9
-- Assumes balances 8000 and 7000 after Tasks 01 and 02.
SELECT * FROM accounts WHERE account_id IN (101, 102);
START TRANSACTION;
UPDATE accounts SET balance = balance - 1000 WHERE account_id = 101;
UPDATE accounts SET balance = balance + 1000 WHERE account_id = 102;
INSERT INTO transactions (account_id, transaction_type, amount, balance_after)
VALUES (101, 'Debit', 1000, 7000), (102, 'Credit', 1000, 8000);
SAVEPOINT after_transfer;
SELECT * FROM accounts WHERE account_id IN (101, 102);
UPDATE accounts SET balance = balance - 100 WHERE account_id = 101;
INSERT INTO transactions (account_id, transaction_type, amount, balance_after)
VALUES (101, 'Fee', 100, 6900);
SELECT * FROM accounts WHERE account_id IN (101, 102);
ROLLBACK TO SAVEPOINT after_transfer;
SELECT * FROM accounts WHERE account_id IN (101, 102);
COMMIT;
SELECT * FROM accounts WHERE account_id IN (101, 102);
SELECT * FROM transactions ORDER BY transaction_id DESC LIMIT 3;
