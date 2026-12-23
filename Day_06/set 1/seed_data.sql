USE retail_sales_db;

-- Insert Customers
INSERT INTO customers VALUES
(1, 'Aarav Kumar', 'Chennai', 'aarav@gmail.com'),
(2, 'Priya Sharma', 'Coimbatore', 'priya@gmail.com'),
(3, 'Rahul Das', 'Chennai', 'rahul@gmail.com'),
(4, 'Meena Raj', 'Madurai', 'meena@gmail.com'),
(5, 'Karthik S', 'Coimbatore', 'karthik@gmail.com'),
(6, 'Divya Nair', 'Salem', 'divya@gmail.com'),
(7, 'Arjun Patel', 'Madurai', 'arjun@gmail.com'),
(8, 'Nisha Devi', 'Salem', 'nisha@gmail.com');

-- Insert Products
INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 50000),
(102, 'Smartphone', 'Electronics', 20000),
(103, 'Headphones', 'Electronics', 2000),
(104, 'Office Chair', 'Furniture', 5000),
(105, 'Study Table', 'Furniture', 8000),
(106, 'Notebook Pack', 'Stationery', 300),
(107, 'Pen Set', 'Stationery', 150),
(108, 'Backpack', 'Accessories', 1200);

-- Insert Orders
INSERT INTO orders VALUES
(101, 1, '2026-01-05', 'PAID'),
(102, 1, '2026-01-12', 'PAID'),
(103, 1, '2026-02-03', 'PAID'),
(104, 1, '2026-02-15', 'PAID'),
(105, 2, '2026-01-07', 'PAID'),
(106, 2, '2026-01-20', NULL),
(107, 2, '2026-02-10', 'PAID'),
(108, 2, '2026-03-05', 'PAID'),
(109, 2, '2026-03-15', 'UNPAID'),
(110, 3, '2026-01-10', 'PAID'),
(111, 3, '2026-02-20', 'PAID'),
(112, 4, '2026-01-15', 'PAID'),
(113, 4, '2026-03-10', 'PAID'),
(114, 5, '2026-02-05', 'PAID'),
(115, 5, '2026-03-12', 'PAID'),
(116, 6, '2026-03-18', 'PAID'),
(117, 7, '2026-02-25', 'PAID');

-- Insert Order Items
INSERT INTO order_items VALUES
(1, 101, 101, 1, 50000),
(2, 101, 103, 2, 2000),
(3, 102, 102, 1, 20000),
(4, 102, 106, 5, 300),
(5, 103, 101, 1, 50000),
(6, 103, 104, 2, 5000),
(7, 104, 105, 1, 8000),
(8, 104, 108, 2, 1200),
(9, 105, 102, 2, 20000),
(10, 105, 103, 1, 2000),
(11, 106, 106, 10, 300),
(12, 106, 107, 5, 150),
(13, 107, 101, 1, 50000),
(14, 107, 108, 1, 1200),
(15, 108, 104, 2, 5000),
(16, 108, 105, 1, 8000),
(17, 109, 102, 1, 20000),
(18, 109, 107, 10, 150),
(19, 110, 103, 3, 2000),
(20, 110, 106, 4, 300),
(21, 111, 101, 1, 50000),
(22, 111, 105, 1, 8000),
(23, 112, 104, 1, 5000),
(24, 112, 108, 2, 1200),
(25, 113, 102, 1, 20000),
(26, 113, 106, 5, 300),
(27, 114, 105, 2, 8000),
(28, 114, 107, 4, 150),
(29, 115, 101, 1, 50000),
(30, 115, 103, 2, 2000),
(31, 116, 108, 3, 1200),
(32, 116, 106, 10, 300),
(33, 117, 104, 1, 5000),
(34, 117, 102, 1, 20000);

SELECT 'customers' AS table_name, COUNT(*) AS total_records
FROM customers

UNION ALL

SELECT 'orders', COUNT(*)
FROM orders

UNION ALL

SELECT 'order_items', COUNT(*)
FROM order_items

UNION ALL

SELECT 'products', COUNT(*)
FROM products;