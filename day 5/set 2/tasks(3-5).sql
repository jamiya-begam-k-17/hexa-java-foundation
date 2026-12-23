USE bank_branch_accounts;

CREATE TABLE operation_test (
    id INT AUTO_INCREMENT PRIMARY KEY,
    test_name VARCHAR(100)
) ENGINE=InnoDB;

INSERT INTO operation_test(test_name)
VALUES ('Record A'), ('Record B'), ('Record C');

DELETE FROM operation_test
WHERE id = 2;

SELECT * FROM operation_test;

TRUNCATE TABLE operation_test;

SELECT * FROM operation_test;

DROP TABLE operation_test;

USE bank_branch_accounts;

INSERT INTO customers
(customer_name, email, phone, address_line, city, postal_code)
VALUES
('Test Customer', 'test@example.com',
 '9000000011', '10 Test Street',
 'Coimbatore', '641001');
 
 UPDATE customers
SET address_line = '25 New Street'
WHERE customer_id = 1;

DELETE FROM account_holders
WHERE account_id = 10
AND customer_id = 10;

SELECT *
FROM accounts
WHERE balance > 50000
AND account_type = 'SAVINGS';

SELECT *
FROM accounts
WHERE account_type = 'SAVINGS'
OR account_type = 'CURRENT';

SELECT *
FROM accounts
WHERE account_type IN
('SAVINGS', 'CURRENT', 'SALARY');

SELECT *
FROM accounts
WHERE balance BETWEEN 20000 AND 100000;

SELECT *
FROM customers
WHERE customer_name LIKE 'A%';

SELECT
    a.account_number,
    a.account_type,
    a.balance,
    a.opened_date,
    c.customer_name,
    b.branch_name
FROM accounts a
JOIN account_holders ah
    ON a.account_id = ah.account_id
JOIN customers c
    ON ah.customer_id = c.customer_id
JOIN branches b
    ON a.branch_id = b.branch_id
WHERE
    a.opened_date BETWEEN '2026-10-01' AND '2026-12-31'
    AND a.balance > 20000
    AND a.account_type IN
    ('SAVINGS', 'CURRENT', 'SALARY', 'FIXED_DEPOSIT')
    AND c.customer_name LIKE '%'
ORDER BY a.opened_date;

ALTER TABLE customers
ADD COLUMN kyc_status VARCHAR(20)
NOT NULL DEFAULT 'PENDING';

describe customers;

RENAME TABLE relationship_managers
TO bank_managers;
SHOW TABLES;

ALTER TABLE customers
DROP INDEX email;

SHOW INDEX FROM customers;
