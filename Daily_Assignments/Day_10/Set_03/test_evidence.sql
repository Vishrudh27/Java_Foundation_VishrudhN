-- DAY 10 Set 03 - Hospital Bed Capacity Control
-- Name: Vishrudh N
-- Batch: 9
-- Run after the sample database setup and triggers.sql.
-- All data-changing tests are commented out to avoid altering existing records.
-- To reproduce the tests, execute each commented block separately in task
-- order on a clean sample database. Expected-error statements will fail.
-- The setup should be executed once; do not duplicate seed data.

USE hospital_bed_capacity;

-- If Workbench blocked the occupancy initialization with Error 1175,
-- and the original sample wards/admissions have been seeded exactly once,
-- run this initialization manually BEFORE installing triggers:
-- SET @previous_safe_updates = @@SQL_SAFE_UPDATES;
-- SET SQL_SAFE_UPDATES = 0;
-- UPDATE wards w
-- LEFT JOIN (
--     SELECT ward_id, COUNT(*) AS total_admissions
--     FROM admissions
--     GROUP BY ward_id
-- ) a ON a.ward_id = w.ward_id
-- SET w.occupied_beds = COALESCE(a.total_admissions, 0);
-- SET SQL_SAFE_UPDATES = @previous_safe_updates;

-- DAY 10 Set 03 Task 01 - Full ward admission
-- Name: Vishrudh N
-- Batch: 9
-- Execute separately to observe the expected error:
-- INSERT INTO admissions
-- (patient_name, ward_id, admission_date)
-- VALUES ('Test Patient', 1, CURDATE());

SELECT * FROM wards WHERE ward_id = 1;

-- Verified: Error Code 1644 (SQLSTATE 45000).
-- Message: Ward is full or does not exist.
-- General Ward: capacity 3, occupied_beds 3.

-- DAY 10 Set 03 Task 02 - Admission audit
-- Name: Vishrudh N
-- Batch: 9
-- Run the following test block together in the same connection:
-- INSERT INTO admissions
-- (patient_name, ward_id, admission_date)
-- VALUES ('Test Patient', 3, CURDATE());
-- SET @admission_id = LAST_INSERT_ID();
-- UPDATE admissions
-- SET ward_id = 2
-- WHERE admission_id = @admission_id;
-- DELETE FROM admissions
-- WHERE admission_id = @admission_id;
-- SELECT admission_id, action_type, old_ward_id, new_ward_id,
--        changed_by, changed_at
-- FROM admission_audit
-- WHERE admission_id = @admission_id
-- ORDER BY audit_id;

-- Read-only query for the admission ID in the original screenshot.
-- A fresh test may generate a different ID.
SELECT admission_id, action_type, old_ward_id, new_ward_id,
       changed_by, changed_at
FROM admission_audit
WHERE admission_id = 21
ORDER BY audit_id;

-- Verified screenshot (admission 21, root@localhost):
-- action_type | old_ward_id | new_ward_id
-- INSERT      | NULL        | 3
-- UPDATE      | 3           | 2
-- DELETE      | 2           | NULL
-- Timestamp: 2026-12-31 19:25:49 for all three rows.
-- Ward occupancy was not displayed in this particular screenshot.

-- DAY 10 Set 03 Task 03 - Multi-row INSERT and rollback
-- Name: Vishrudh N
-- Batch: 9

-- Execute separately to observe the expected error:
-- INSERT INTO admissions
-- (patient_name, ward_id, admission_date)
-- VALUES ('Patient A', 2, CURDATE()),
--        ('Patient B', 2, CURDATE());

SELECT w.ward_id, w.ward_name,
       w.capacity, w.occupied_beds,
       COUNT(a.admission_id) AS actual_admissions
FROM wards w
LEFT JOIN admissions a ON w.ward_id = a.ward_id
WHERE w.ward_id = 2
GROUP BY w.ward_id, w.ward_name,
         w.capacity, w.occupied_beds;

-- Verified: Error Code 1644. Ward is full or does not exist.
-- Surgical Ward (2): capacity 4, occupied_beds 3, actual_admissions 3.
-- InnoDB rolled back the entire INSERT and related trigger changes.

-- Supplemental read-only check (not separately captured in screenshots):
SELECT w.ward_id, w.ward_name, w.capacity, w.occupied_beds,
       COUNT(a.admission_id) AS actual_admissions
FROM wards w
LEFT JOIN admissions a ON w.ward_id = a.ward_id
GROUP BY w.ward_id, w.ward_name, w.capacity, w.occupied_beds
ORDER BY w.ward_id;

-- DAY 10 Set 03 Task 04 - CHECK vs trigger vs procedure
-- Name: Vishrudh N
-- Batch: 9
-- See Justification_Note.md.

-- DAY 10 Set 03 Task 05 - JDBC trigger tests
-- Name: Vishrudh N
-- Batch: 9
-- See Justification_Note.md for the proposed application-layer test.
-- JDBC execution is not verified.

-- List deployed triggers (additional read-only check).
SELECT TRIGGER_NAME, ACTION_TIMING, EVENT_MANIPULATION, EVENT_OBJECT_TABLE
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'hospital_bed_capacity'
ORDER BY TRIGGER_NAME;
