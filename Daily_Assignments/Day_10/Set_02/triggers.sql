-- DAY 10 Set 01 Task 01
-- Name: Vishrudh N
-- Batch: 9
-- Retail Price Change Audit
-- Run after day10_set01_retail_setup.sql.

USE retail_price_audit;

-- Record each actual change to the selling price.
DROP TRIGGER IF EXISTS trg_price_audit;

DELIMITER $$
CREATE TRIGGER trg_price_audit
AFTER UPDATE ON product_price
FOR EACH ROW
BEGIN
    IF OLD.selling_price <> NEW.selling_price THEN
        INSERT INTO price_audit
        (product_id, old_price, new_price, changed_by, changed_at)
        VALUES
        (NEW.product_id, OLD.selling_price,
         NEW.selling_price, USER(), NOW());
    END IF;
END $$
DELIMITER ;

-- DAY 10 Set 01 Task 02
-- Name: Vishrudh N
-- Batch: 9

-- Reject updates that would set the selling price below cost.
DROP TRIGGER IF EXISTS trg_price_validation;

DELIMITER $$
CREATE TRIGGER trg_price_validation
BEFORE UPDATE ON product_price
FOR EACH ROW
BEGIN
    IF NEW.selling_price < NEW.cost_price THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Selling price cannot be below cost price';
    END IF;
END $$
DELIMITER ;

-- DROP TRIGGER above replaces existing trigger definitions only.
-- It does not delete product or audit records.
