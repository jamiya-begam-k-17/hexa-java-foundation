CREATE DATABASE IF NOT EXISTS retail_returns_db;
USE retail_returns_db;

-- 1. Regions
CREATE TABLE regions (
    region_id INT PRIMARY KEY,
    region_name VARCHAR(50)
);

-- 2. Stores
CREATE TABLE stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100),
    region_id INT,
    FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

-- 3. Employees
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    store_id INT,
    manager_id INT NULL,
    FOREIGN KEY (store_id) REFERENCES stores(store_id),
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

-- 4. Customers
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

-- 5. Products
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- 6. Sales
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    store_id INT,
    product_id INT,
    quantity INT,
    sale_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 7. Returns
CREATE TABLE returns (
    return_id INT PRIMARY KEY,
    sale_id INT,
    customer_id INT,
    store_id INT,
    product_id INT,
    quantity INT,
    return_date DATE,
    reason VARCHAR(100),
    FOREIGN KEY (sale_id) REFERENCES sales(sale_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 8. Refunds
CREATE TABLE refunds (
    refund_id INT PRIMARY KEY,
    return_id INT NULL,
    customer_id INT NULL,
    refund_amount DECIMAL(10,2),
    refund_date DATE,
    FOREIGN KEY (return_id) REFERENCES returns(return_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


USE retail_returns_db;

-- REGIONS
INSERT INTO regions VALUES
(1, 'South'),
(2, 'North'),
(3, 'West');

-- STORES
INSERT INTO stores VALUES
(1, 'Chennai Central', 1),
(2, 'Coimbatore Mall', 1),
(3, 'Bangalore Store', 1),
(4, 'Delhi Central', 2),
(5, 'Mumbai Mall', 3),
(6, 'Pune Store', 3);

-- EMPLOYEES
INSERT INTO employees VALUES
(101, 'Arun', 1, NULL),
(102, 'Priya', 1, 101),
(103, 'Karthik', 2, NULL),
(104, 'Divya', 2, 103),
(105, 'Rahul', 3, NULL),
(106, 'Meena', 3, 105),
(107, 'Amit', 4, NULL),
(108, 'Sneha', 5, NULL);

-- CUSTOMERS
INSERT INTO customers VALUES
(1, 'John', 'Chennai'),
(2, 'Priya', 'Coimbatore'),
(3, 'David', 'Bangalore'),
(4, 'Sara', 'Delhi'),
(5, 'Ravi', 'Mumbai'),
(6, 'Anu', 'Pune'),
(7, 'Kumar', 'Chennai'),
(8, 'Meera', 'Coimbatore');

-- PRODUCTS
INSERT INTO products VALUES
(201, 'Laptop', 'Electronics', 50000),
(202, 'Mouse', 'Accessories', 1000),
(203, 'Keyboard', 'Accessories', 2000),
(204, 'Mobile', 'Electronics', 20000),
(205, 'Headphones', 'Audio', 3000),
(206, 'Monitor', 'Electronics', 15000);

-- SALES
INSERT INTO sales VALUES
(1001, 1, 1, 201, 10, '2026-01-01'),
(1002, 2, 1, 202, 20, '2026-01-02'),
(1003, 3, 2, 203, 15, '2026-01-03'),
(1004, 4, 2, 204, 10, '2026-01-04'),
(1005, 5, 3, 205, 20, '2026-01-05'),
(1006, 6, 3, 206, 10, '2026-01-06'),
(1007, 7, 4, 201, 15, '2026-01-07'),
(1008, 8, 5, 202, 30, '2026-01-08'),
(1009, 1, 1, 203, 10, '2026-01-09'),
(1010, 2, 2, 205, 20, '2026-01-10'),
(1011, 3, 3, 204, 15, '2026-01-11'),
(1012, 4, 4, 206, 20, '2026-01-12');

-- RETURNS
INSERT INTO returns VALUES
(301, 1001, 1, 1, 201, 3, '2026-01-15', 'Defective'),
(302, 1002, 2, 1, 202, 5, '2026-01-16', 'Damaged'),
(303, 1003, 3, 2, 203, 2, '2026-01-17', 'Wrong item'),
(304, 1004, 4, 2, 204, 4, '2026-01-18', 'Defective'),
(305, 1005, 5, 3, 205, 2, '2026-01-19', 'Damaged'),
(306, 1007, 7, 4, 201, 5, '2026-01-20', 'Defective'),
(307, 1008, 8, 5, 202, 3, '2026-01-21', 'Wrong item'),
(308, 1010, 2, 2, 205, 1, '2026-01-22', 'Damaged');

-- REFUNDS
INSERT INTO refunds VALUES
(401, 301, 1, 150000, '2026-01-16'),
(402, 302, 2, 5000, '2026-01-17'),
(403, 304, 4, 80000, '2026-01-19'),
(404, 305, 5, 6000, '2026-01-20'),
(405, 306, 7, 250000, '2026-01-21'),
(406, 307, 8, 3000, '2026-01-22'),
(407, NULL, NULL, 1000, '2026-01-23');

SHOW TABLES;

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM stores;
SELECT * FROM employees;
SELECT * FROM sales;
SELECT * FROM returns;
SELECT * FROM refunds;
SELECT * FROM regions;