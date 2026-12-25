-- LOGISTICS MANAGEMENT DATABASE

CREATE DATABASE IF NOT EXISTS LogisticsDB;
USE LogisticsDB;

-- Drop tables in FK-safe order
DROP TABLE IF EXISTS delivery_events;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS carriers;
DROP TABLE IF EXISTS hubs;

-- 1. HUBS

CREATE TABLE hubs (
    hub_id INT PRIMARY KEY,
    hub_name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL
);

INSERT INTO hubs VALUES
(1, 'Central Hub', 'Chennai'),
(2, 'North Hub', 'Delhi'),
(3, 'West Hub', 'Mumbai'),
(4, 'South Hub', 'Coimbatore');

-- 2. CARRIERS

CREATE TABLE carriers (
    carrier_id INT PRIMARY KEY,
    carrier_name VARCHAR(100) NOT NULL
);

INSERT INTO carriers VALUES
(1, 'FastTrack Logistics'),
(2, 'BlueDart Express'),
(3, 'SpeedWay Cargo');

-- 3. CUSTOMERS

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(100)
);

INSERT INTO customers VALUES
(101, 'Arun Kumar', 'Chennai'),
(102, 'Priya Sharma', 'Delhi'),
(103, 'Rahul Mehta', 'Mumbai'),
(104, 'Sneha Raj', 'Coimbatore');

-- 4. EMPLOYEES

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    job_role VARCHAR(100),
    supervisor_id INT,
    FOREIGN KEY (supervisor_id)
        REFERENCES employees(employee_id)
);

INSERT INTO employees VALUES
(1, 'Karthik', 'Regional Manager', NULL),
(2, 'Divya', 'Hub Manager', 1),
(3, 'Arun', 'Delivery Supervisor', 2),
(4, 'Meena', 'Delivery Executive', 2),
(5, 'Vijay', 'Delivery Executive', 3);

-- 5. SHIPMENTS

CREATE TABLE shipments (
    shipment_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    carrier_id INT NOT NULL,
    origin_hub_id INT NOT NULL,
    destination_hub_id INT NOT NULL,
    employee_id INT,
    shipping_cost DECIMAL(10,2),
    shipment_date DATE,
    expected_delivery DATE,
    actual_delivery DATE,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (carrier_id)
        REFERENCES carriers(carrier_id),

    FOREIGN KEY (origin_hub_id)
        REFERENCES hubs(hub_id),

    FOREIGN KEY (destination_hub_id)
        REFERENCES hubs(hub_id),

    FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
);

INSERT INTO shipments VALUES
(1001, 101, 1, 1, 2, 3, 1200, '2026-12-01', '2026-12-04', '2026-12-07'),
(1002, 101, 2, 2, 3, 4, 1800, '2026-12-02', '2026-12-05', '2026-12-05'),
(1003, 101, 3, 3, 4, 5, 1500, '2026-12-03', '2026-12-06', '2026-12-10'),
(1004, 101, 1, 2, 1, 3, 2200, '2026-12-04', '2026-12-07', '2026-12-07'),

(1005, 102, 2, 1, 3, 4, 1800, '2026-12-05', '2026-12-08', '2026-12-12'),
(1006, 102, 1, 3, 2, 5, 2500, '2026-12-06', '2026-12-09', '2026-12-11'),
(1007, 102, 3, 2, 1, 3, 900, '2026-12-07', '2026-12-10', '2026-12-10'),

(1008, 103, 1, 1, 2, 4, 1200, '2026-12-08', '2026-12-11', '2026-12-16'),
(1009, 103, 2, 2, 3, 5, 3000, '2026-12-09', '2026-12-12', '2026-12-12'),
(1010, 103, 3, 3, 1, 3, 1700, '2026-12-10', '2026-12-13', '2026-12-17'),

(1011, 104, 1, 1, 3, 4, 2000, '2026-12-11', '2026-12-14', '2026-12-14'),
(1012, 104, 2, 3, 2, 5, 2500, '2026-12-12', '2026-12-15', '2026-12-19'),
(1013, 104, 3, 2, 1, 3, 1100, '2026-12-13', '2026-12-16', NULL),

(1014, 101, 2, 1, 4, 4, 1500, '2026-12-14', '2026-12-17', NULL),
(1015, 102, 3, 3, 4, 5, 1500, '2026-12-15', '2026-12-18', NULL);

-- 6. DELIVERY EVENTS

CREATE TABLE delivery_events (
    event_id INT PRIMARY KEY,
    shipment_id INT NOT NULL,
    event_type VARCHAR(100),
    event_date DATE,
    location VARCHAR(100),

    FOREIGN KEY (shipment_id)
        REFERENCES shipments(shipment_id)
);

INSERT INTO delivery_events VALUES
(1, 1001, 'Picked Up', '2026-12-01', 'Chennai'),
(2, 1001, 'In Transit', '2026-12-02', 'Bangalore'),
(3, 1001, 'Delayed', '2026-12-05', 'Delhi'),
(4, 1001, 'Delivered', '2026-12-07', 'Delhi'),

(5, 1002, 'Picked Up', '2026-12-02', 'Delhi'),
(6, 1002, 'Delivered', '2026-12-05', 'Mumbai'),

(7, 1003, 'Picked Up', '2026-12-03', 'Mumbai'),
(8, 1003, 'Delayed', '2026-12-08', 'Coimbatore'),
(9, 1003, 'Delivered', '2026-12-10', 'Coimbatore'),

(10, 1005, 'Picked Up', '2026-12-05', 'Chennai'),
(11, 1005, 'Delayed', '2026-12-10', 'Mumbai'),
(12, 1005, 'Delivered', '2026-12-12', 'Mumbai'),

(13, 1008, 'Picked Up', '2026-12-08', 'Chennai'),
(14, 1008, 'Delayed', '2026-12-14', 'Delhi'),
(15, 1008, 'Delivered', '2026-12-16', 'Delhi'),

(16, 1013, 'Picked Up', '2026-12-13', 'Delhi'),
(17, 1013, 'In Transit', '2026-12-15', 'Chennai'),

(18, 1014, 'Picked Up', '2026-12-14', 'Chennai'),
(19, 1014, 'In Transit', '2026-12-16', 'Coimbatore');

-- CHECK YOUR TABLES

SELECT * FROM hubs;
SELECT * FROM carriers;
SELECT * FROM customers;
SELECT * FROM employees;
SELECT * FROM shipments;
SELECT * FROM delivery_events;

INSERT INTO customers
VALUES (105, 'Ananya', 'Bangalore');