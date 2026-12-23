-- SET 3: TELECOM USAGE AND BILLING
-- schema.sql

CREATE DATABASE IF NOT EXISTS telecom_billing;
USE telecom_billing;

CREATE TABLE plans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(100) NOT NULL,
    monthly_fee DECIMAL(10,2) NOT NULL,
    data_limit_gb DECIMAL(10,2) NOT NULL,
    call_limit_minutes INT
);

CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY,
    subscriber_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(15),
    circle VARCHAR(50),
    plan_id INT,
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
);

CREATE TABLE call_records (
    call_id INT PRIMARY KEY,
    subscriber_id INT,
    call_date DATE,
    duration_minutes DECIMAL(8,2),
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);

CREATE TABLE usage_records (
    usage_id INT PRIMARY KEY,
    subscriber_id INT,
    usage_date DATE,
    data_used_gb DECIMAL(8,2),
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);

CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY,
    invoice_number VARCHAR(30) NOT NULL,
    subscriber_id INT,
    invoice_date DATE,
    due_date DATE,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);
