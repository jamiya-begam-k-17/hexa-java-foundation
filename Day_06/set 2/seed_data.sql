USE insurance_db;

-- Insert Customers
INSERT INTO customers VALUES
(1, 'Arun Kumar', '1995-05-12', 'Chennai'),
(2, 'Priya Sharma', '1988-08-20', 'Coimbatore'),
(3, 'Rahul Das', '1975-03-15', 'Madurai'),
(4, 'Meena Raj', '2000-11-10', 'Salem'),
(5, 'Karthik S', '1965-06-25', 'Chennai'),
(6, 'Divya Nair', '1992-09-18', 'Coimbatore'),
(7, 'Arjun Patel', '1980-01-05', 'Madurai'),
(8, 'Nisha Devi', '2003-04-22', 'Salem'),
(9, 'Vijay Kumar', '1970-12-12', 'Chennai'),
(10, 'Anitha Roy', '1998-07-30', 'Coimbatore');

-- Insert Products
INSERT INTO products VALUES
(101, 'Health Insurance'),
(102, 'Motor Insurance'),
(103, 'Life Insurance'),
(104, 'Travel Insurance');

-- Insert Agents
INSERT INTO agents VALUES
(201, 'Suresh'),
(202, 'Priya'),
(203, 'Ramesh'),
(204, 'Divya'),
(205, 'Karthik'),
(206, 'Anand');

-- Insert Policies
INSERT INTO policies VALUES
(1001, 'POL100001', 1, 101, 201, '2026-01-01',
 DATE_ADD(CURDATE(), INTERVAL 5 DAY), 'ACTIVE'),

(1002, 'POL100002', 2, 101, 202, '2026-02-01',
 DATE_ADD(CURDATE(), INTERVAL 15 DAY), 'ACTIVE'),

(1003, 'POL100003', 3, 102, 201, '2026-01-15',
 '2027-01-15', 'ACTIVE'),

(1004, 'POL100004', 4, 102, 203, '2026-03-01',
 '2027-03-01', 'ACTIVE'),

(1005, 'POL100005', 5, 103, 204, '2026-02-15',
 '2027-02-15', 'ACTIVE'),

(1006, 'POL100006', 6, 104, 205, '2026-03-10',
 '2027-03-10', 'ACTIVE'),

(1007, 'POL100007', 7, 103, 201, '2026-04-01',
 DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'ACTIVE'),

(1008, 'POL100008', 8, 101, 202, '2026-04-15',
 '2027-04-15', 'ACTIVE'),

(1009, 'POL100009', 9, 102, 203, '2026-05-01',
 '2026-05-01', 'EXPIRED'),

(1010, 'POL100010', 10, 104, 204, '2026-06-01',
 '2027-06-01', 'ACTIVE'),

(1011, 'POL100011', 1, 102, 205, '2026-07-01',
 '2027-07-01', 'ACTIVE'),

(1012, 'POL100012', 2, 103, 206, '2026-08-01',
 '2027-08-01', 'ACTIVE');

-- Insert Premiums
INSERT INTO premiums VALUES
(1, 1001, 100000, '2026-01-01'),
(2, 1002, 80000, '2026-02-01'),
(3, 1003, 50000, '2026-01-15'),
(4, 1004, 60000, '2026-03-01'),
(5, 1005, 120000, '2026-02-15'),
(6, 1006, 30000, '2026-03-10'),
(7, 1007, 90000, '2026-04-01'),
(8, 1008, 70000, '2026-04-15'),
(9, 1009, 40000, '2026-05-01'),
(10, 1010, 25000, '2026-06-01'),
(11, 1011, 55000, '2026-07-01'),
(12, 1012, 110000, '2026-08-01');

-- Insert Claims
INSERT INTO claims VALUES
(301, 1001, 70000, '2026-02-10', 'APPROVED'),
(302, 1002, 20000, '2026-03-15', 'APPROVED'),
(303, 1003, 40000, '2026-04-10', 'APPROVED'),
(304, 1004, 40000, '2026-05-12', 'APPROVED'),
(305, 1005, 10000, '2026-06-15', 'APPROVED'),
(306, 1006, 25000, '2026-07-10', 'APPROVED'),
(307, 1011, 15000, '2026-08-20', 'PENDING');