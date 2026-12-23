SELECT *
FROM suppliers
WHERE supplier_name = 'ABC Suppliers';

UPDATE suppliers SET supplier_phone = '9998887770' WHERE supplier_name = 'ABC Suppliers';
SELECT * FROM suppliers WHERE supplier_name = 'ABC Suppliers';

SELECT * FROM products WHERE sku = 'SKU010';
DELETE FROM products WHERE sku = 'SKU010';
SELECT * FROM products WHERE sku = 'SKU010';
SELECT COUNT(*) AS total_products FROM products;
SHOW TABLES FROM information_schema;
SHOW TABLES FROM mysql;
SHOW TABLES FROM performance_schema;
SHOW TABLES FROM sys;

SELECT
    TABLE_NAME,
    ENGINE,
    TABLE_ROWS
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'retail_inventory'
AND TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
