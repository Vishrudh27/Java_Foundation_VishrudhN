-- DAY 05 Set 02 Task 03
-- Name: Vishrudh N
-- Batch: 9

USE bank_branch_accounts;

CREATE TABLE test_accounts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    account_name VARCHAR(50)
) ENGINE = InnoDB;

INSERT INTO test_accounts (account_name)
VALUES ('Arun'), ('Priya'), ('Karthik');
SELECT * FROM test_accounts;

-- DELETE and rollback
START TRANSACTION;
DELETE FROM test_accounts;
SELECT * FROM test_accounts;
ROLLBACK;
SELECT * FROM test_accounts;

START TRANSACTION;
DELETE FROM test_accounts;
INSERT INTO test_accounts (account_name) VALUES ('Ravi');
COMMIT;
SELECT * FROM test_accounts;

-- TRUNCATE and rollback
START TRANSACTION;
TRUNCATE TABLE test_accounts;
ROLLBACK;
SELECT * FROM test_accounts;
INSERT INTO test_accounts (account_name) VALUES ('Kumar');
COMMIT;
SELECT * FROM test_accounts;

-- DROP and rollback
START TRANSACTION;
DROP TABLE test_accounts;
ROLLBACK;
SHOW TABLES;
