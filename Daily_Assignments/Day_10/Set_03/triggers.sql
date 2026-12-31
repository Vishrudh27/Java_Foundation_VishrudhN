-- Hospital Bed Capacity Control
-- Run after day10_set03_hospital_setup.sql (once on a fresh sample database).
-- Existing trigger definitions are replaced; table records are preserved.

-- DAY 10 Set 03 Task 01
-- Name: Vishrudh N
-- Batch: 9
USE hospital_bed_capacity;

DROP TRIGGER IF EXISTS trg_ward_capacity;

DELIMITER $$

CREATE TRIGGER trg_ward_capacity
BEFORE INSERT ON admissions
FOR EACH ROW
BEGIN
    UPDATE wards
    SET occupied_beds = occupied_beds + 1
    WHERE ward_id = NEW.ward_id
    AND occupied_beds < capacity;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
            'Ward is full or does not exist';
    END IF;
END $$

DELIMITER ;

-- DAY 10 Set 03 Task 02
-- Name: Vishrudh N
-- Batch: 9
USE hospital_bed_capacity;

DROP TRIGGER IF EXISTS trg_admission_insert;
DROP TRIGGER IF EXISTS trg_admission_update;
DROP TRIGGER IF EXISTS trg_admission_delete;
DELIMITER $$

CREATE TRIGGER trg_admission_insert
AFTER INSERT ON admissions
FOR EACH ROW
BEGIN
    INSERT INTO admission_audit
    (admission_id, action_type, new_patient_name,
     new_ward_id, new_admission_date, changed_by)
    VALUES
    (NEW.admission_id, 'INSERT', NEW.patient_name,
     NEW.ward_id, NEW.admission_date, USER());
END $$

CREATE TRIGGER trg_admission_update
AFTER UPDATE ON admissions
FOR EACH ROW
BEGIN
    IF OLD.ward_id <> NEW.ward_id THEN
        UPDATE wards
        SET occupied_beds = occupied_beds + 1
        WHERE ward_id = NEW.ward_id
        AND occupied_beds < capacity;

        IF ROW_COUNT() = 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Ward is full';
        END IF;

        UPDATE wards
        SET occupied_beds = occupied_beds - 1
        WHERE ward_id = OLD.ward_id;
    END IF;

    INSERT INTO admission_audit
    (admission_id, action_type, old_patient_name,
     new_patient_name, old_ward_id, new_ward_id,
     old_admission_date, new_admission_date, changed_by)
    VALUES
    (NEW.admission_id, 'UPDATE', OLD.patient_name,
     NEW.patient_name, OLD.ward_id, NEW.ward_id,
     OLD.admission_date, NEW.admission_date, USER());
END $$

CREATE TRIGGER trg_admission_delete
AFTER DELETE ON admissions
FOR EACH ROW
BEGIN
    UPDATE wards
    SET occupied_beds = occupied_beds - 1
    WHERE ward_id = OLD.ward_id;

    INSERT INTO admission_audit
    (admission_id, action_type, old_patient_name,
     old_ward_id, old_admission_date, changed_by)
    VALUES
    (OLD.admission_id, 'DELETE', OLD.patient_name,
     OLD.ward_id, OLD.admission_date, USER());
END $$
DELIMITER ;
