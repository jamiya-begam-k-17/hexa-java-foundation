CREATE DATABASE bank_loan_db;
USE bank_loan_db;

-- 1. BRANCHES
CREATE TABLE branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(100),
    city VARCHAR(50)
);

-- 2. CUSTOMERS
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    phone VARCHAR(15)
);

-- 3. LOANS
CREATE TABLE loans (
    loan_id INT PRIMARY KEY,
    customer_id INT,
    branch_id INT,
    loan_amount DECIMAL(12,2),
    interest_rate DECIMAL(5,2),
    loan_date DATE,
    total_installments INT,
    paid_installments INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);

-- 4. REPAYMENTS
CREATE TABLE repayments (
    repayment_id INT PRIMARY KEY,
    loan_id INT,
    repayment_date DATE,
    amount DECIMAL(12,2),
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);

-- 5. GUARANTORS
CREATE TABLE guarantors (
    guarantor_id INT PRIMARY KEY,
    guarantor_name VARCHAR(100)
);

-- 6. LOAN GUARANTORS
CREATE TABLE loan_guarantors (
    loan_id INT,
    guarantor_id INT,
    PRIMARY KEY (loan_id, guarantor_id),
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id),
    FOREIGN KEY (guarantor_id) REFERENCES guarantors(guarantor_id)
);


-- BRANCHES
INSERT INTO branches VALUES
(1, 'Chennai Main', 'Chennai'),
(2, 'Coimbatore', 'Coimbatore'),
(3, 'Bangalore', 'Bangalore'),
(4, 'Madurai', 'Madurai'),
(5, 'Salem', 'Salem');

-- CUSTOMERS
INSERT INTO customers VALUES
(101, 'Arun', 'Chennai', '9876500001'),
(102, 'Priya', 'Coimbatore', '9876500002'),
(103, 'Karthik', 'Chennai', '9876500003'),
(104, 'Divya', 'Bangalore', '9876500004'),
(105, 'Rahul', 'Madurai', '9876500005'),
(106, 'Meena', 'Coimbatore', '9876500006'),
(107, 'Sanjay', 'Salem', '9876500007'),
(108, 'Nisha', 'Chennai', '9876500008'),
(109, 'Vikram', 'Bangalore', '9876500009'),
(110, 'Anitha', 'Madurai', '9876500010');

-- LOANS
INSERT INTO loans VALUES
(1001, 101, 1, 500000, 8.5, '2025-01-10', 24, 10),
(1002, 102, 2, 300000, 9.0, '2025-02-15', 24, 20),
(1003, 103, 1, 800000, 8.0, '2025-03-20', 36, 15),
(1004, 101, 2, 200000, 9.5, '2025-04-10', 12, 5),
(1005, 104, 3, 1000000, 7.5, '2025-01-05', 36, 30),
(1006, 105, 4, 150000, 10.0, '2025-05-12', 12, 3),
(1007, 106, 2, 450000, 8.5, '2025-06-15', 24, 8),
(1008, 107, 3, 900000, 7.8, '2025-02-01', 36, 12),
(1009, 108, 1, 250000, 9.2, '2025-07-10', 24, 18),
(1010, 109, 3, 1200000, 7.0, '2025-03-01', 48, 20),
(1011, 103, 2, 350000, 8.8, '2025-08-15', 24, 5),
(1012, 110, 4, 600000, 8.2, '2025-09-10', 36, 2),
(1013, 102, 1, 150000, 9.5, '2025-10-10', 12, 8);

-- REPAYMENTS
INSERT INTO repayments VALUES
(1, 1001, '2026-11-10', 20000),
(2, 1001, '2026-12-10', 20000),
(3, 1002, '2026-12-01', 15000),
(4, 1003, '2026-08-10', 25000),
(5, 1004, '2026-07-10', 12000),
(6, 1005, '2026-12-15', 30000),
(7, 1006, '2026-09-01', 10000),
(8, 1007, '2026-11-20', 18000),
(9, 1008, '2026-06-01', 25000),
(10, 1009, '2026-12-05', 12000),
(11, 1010, '2026-12-12', 35000),
(12, 1011, '2026-07-15', 15000),
(13, 1012, '2026-08-01', 20000),
(14, 1013, '2026-12-20', 10000);

-- GUARANTORS
INSERT INTO guarantors VALUES
(101, 'Arun'),
(102, 'Priya'),
(103, 'Karthik'),
(104, 'Divya'),
(105, 'Rahul'),
(106, 'Meena'),
(107, 'Sanjay'),
(108, 'Nisha'),
(109, 'Vikram'),
(110, 'Anitha'),
(111, 'Mohan'),
(112, 'Lakshmi');

-- LOAN GUARANTORS
INSERT INTO loan_guarantors VALUES
(1001, 102),
(1001, 103),
(1002, 101),
(1003, 104),
(1004, 101),
(1005, 105),
(1006, 106),
(1007, 103),
(1008, 110),
(1009, 111),
(1010, 102),
(1011, 101),
(1012, 112),
(1013, 108);

insert into customers values
(111, 'Hemalatha', 'Madurai', '9876500010');
select * from branches;
select * from customers;
select * from loans;
select * from repayments;
select * from guarantors;
select * from loan_guarantors