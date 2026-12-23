USE retail_inventory;

-- Insert Suppliers

INSERT INTO suppliers
(supplier_name, supplier_phone)
VALUES
('ABC Suppliers','9876543210'),
('XYZ Suppliers','9876501234'),
('Metro Distributors','9845012345'),
('Prime Tech Supply','9894012345'),
('Southern Wholesale','9789012345'),
('Greenline Traders','9790011223'),
('Nova Components','9884011223'),
('Citywide Supply','9840011223'),
('Bright Star Imports','9791011223'),
('Apex Retail Partners','9885011223');


-- Insert Categories

INSERT INTO categories (category_name)
VALUES
('Electronics'),
('Accessories'),
('Computers'),
('Networking'),
('Office Supplies'),
('Storage'),
('Audio'),
('Peripherals'),
('Mobile Accessories'),
('Home Appliances');


-- Insert Warehouses

INSERT INTO warehouses (warehouse_name)
VALUES
('Chennai'),
('Coimbatore'),
('Madurai'),
('Trichy'),
('Salem'),
('Erode'),
('Tirunelveli'),
('Vellore'),
('Hosur'),
('Thanjavur');


-- Insert Products

INSERT INTO products
(sku, product_name, category_id,
 supplier_id, warehouse_id, quantity, reorder_level)
VALUES
('SKU001','Laptop',1,1,1,20,5),
('SKU002','Wireless Mouse',2,1,1,50,10),
('SKU003','Keyboard',8,2,2,30,8),
('SKU004','Router',4,3,3,15,5),
('SKU005','USB Drive',6,4,4,100,20),
('SKU006','Headphones',7,5,5,25,7),
('SKU007','Monitor',1,6,6,18,6),
('SKU008','Webcam',8,7,7,22,5),
('SKU009','Phone Charger',9,8,8,60,15),
('SKU010','Electric Kettle',10,9,9,12,4);

-- 3.2 Verify Inserted Records 

SELECT * FROM suppliers;

SELECT * FROM categories;

SELECT * FROM warehouses;

SELECT * FROM products;


SELECT 'suppliers' AS table_name,
COUNT(*) AS total_rows FROM suppliers
UNION ALL
SELECT 'categories', COUNT(*) FROM categories
UNION ALL
SELECT 'warehouses', COUNT(*) FROM warehouses
UNION ALL
SELECT 'products', COUNT(*) FROM products;

INSERT INTO products
VALUES ('SKU001','Duplicate Laptop',
1,1,1,5,2);

INSERT INTO products VALUES ('SKU011','Invalid Product',1,999,1,5,2);
INSERT INTO products VALUES ('SKU012','Negative Stock',1,1,1,-5,2);
INSERT INTO products VALUES ('SKU013',NULL,1,1,1,5,2);

