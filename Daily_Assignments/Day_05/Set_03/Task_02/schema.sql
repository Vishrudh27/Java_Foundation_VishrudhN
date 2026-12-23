-- DAY 05 Set 03 Task 02
-- Name: Vishrudh N
-- Batch: 9

CREATE DATABASE hospital_patient_records;
USE hospital_patient_records;

CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
) ENGINE=InnoDB;

CREATE TABLE visits (
    visit_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(200) NOT NULL,
    prescription VARCHAR(255),
    CONSTRAINT chk_visit_date CHECK (visit_date >= '1900-01-01'),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
) ENGINE=InnoDB;

CREATE TABLE billing (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    visit_id INT NOT NULL UNIQUE,
    bill_amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    CONSTRAINT chk_bill_amount CHECK (bill_amount >= 0),
    FOREIGN KEY (visit_id) REFERENCES visits(visit_id)
) ENGINE=InnoDB;

DELIMITER $$
CREATE TRIGGER check_visit_insert BEFORE INSERT ON visits
FOR EACH ROW
BEGIN
    IF NEW.visit_date > CURDATE() THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Visit date cannot be in the future';
    END IF;
END$$
CREATE TRIGGER check_visit_update BEFORE UPDATE ON visits
FOR EACH ROW
BEGIN
    IF NEW.visit_date > CURDATE() THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Visit date cannot be in the future';
    END IF;
END$$
DELIMITER ;

SHOW TABLES;
