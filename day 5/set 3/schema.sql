CREATE DATABASE IF NOT EXISTS hospital_records;
USE hospital_records;

-- 1. Patients
CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender VARCHAR(10),
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255) NOT NULL
);

-- 2. Departments
CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100)
);

-- 3. Doctors
CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    department_id INT NOT NULL,
    phone VARCHAR(15) UNIQUE,
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- 4. Visits
CREATE TABLE visits (
    visit_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(255) NOT NULL,
    prescription TEXT,
    CONSTRAINT chk_visit_date
        CHECK (visit_date >= '1900-01-01'),
    FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (doctor_id)
        REFERENCES doctors(doctor_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- 5. Billing
CREATE TABLE billing (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    visit_id INT NOT NULL UNIQUE,
    bill_amount DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    bill_status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    billing_date DATE,
    CONSTRAINT chk_bill_amount
        CHECK (bill_amount >= 0),
    CONSTRAINT chk_bill_status
        CHECK (bill_status IN ('OPEN', 'PAID', 'CANCELLED')),
    FOREIGN KEY (visit_id)
        REFERENCES visits(visit_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- Prevent future visit dates
DELIMITER //

CREATE TRIGGER trg_check_visit_date
BEFORE INSERT ON visits
FOR EACH ROW
BEGIN
    IF NEW.visit_date > CURRENT_DATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Visit date cannot be in the future';
    END IF;
END //

CREATE TRIGGER trg_check_visit_date_update
BEFORE UPDATE ON visits
FOR EACH ROW
BEGIN
    IF NEW.visit_date > CURRENT_DATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Visit date cannot be in the future';
    END IF;
END //

DELIMITER ;
