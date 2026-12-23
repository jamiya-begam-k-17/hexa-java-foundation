USE bank_branch_accounts;

INSERT INTO branches
(branch_code, branch_name, branch_address) VALUES
('BR001','Coimbatore Main','100 Avinashi Road, Coimbatore'),
('BR002','Peelamedu','22 Hope College Road, Coimbatore'),
('BR003','RS Puram','15 DB Road, Coimbatore'),
('BR004','Chennai Central','10 Anna Salai, Chennai'),
('BR005','T Nagar','25 Usman Road, Chennai'),
('BR006','Bengaluru MG Road','18 MG Road, Bengaluru'),
('BR007','Mysuru City','7 Sayyaji Rao Road, Mysuru'),
('BR008','Madurai Main','12 West Masi Street, Madurai'),
('BR009','Salem Main','5 Omalur Road, Salem'),
('BR010','Tiruppur Main','9 Avinashi Road, Tiruppur');

INSERT INTO customers
(customer_name,email,phone,address_line,city,postal_code) VALUES
('Arun Kumar','arun@example.com','9000000001','12 Lake View Road','Coimbatore','641001'),
('Meena Devi','meena@example.com','9000000002','8 Park Street','Coimbatore','641004'),
('Rahul Das','rahul@example.com','9000000003','21 Gandhi Road','Chennai','600002'),
('Nisha Roy','nisha@example.com','9000000004','4 School Road','Chennai','600017'),
('Karthik S','karthik@example.com','9000000005','17 Temple Street','Bengaluru','560001'),
('Divya M','divya@example.com','9000000006','3 Cross Street','Mysuru','570001'),
('Farhan Ali','farhan@example.com','9000000007','19 Market Road','Madurai','625001'),
('Priya N','priya@example.com','9000000008','6 Rose Avenue','Salem','636001'),
('Sanjay R','sanjay@example.com','9000000009','11 North Street','Tiruppur','641601'),
('Asha B','asha@example.com','9000000010','2 River Road','Coimbatore','641012');

INSERT INTO relationship_managers
(manager_name,email,branch_id) VALUES
('Ramesh Iyer','ramesh.manager@example.com',1),
('Kavitha S','kavitha.manager@example.com',2),
('John Peter','john.manager@example.com',3),
('Anita Rao','anita.manager@example.com',4),
('Suresh K','suresh.manager@example.com',5),
('Manoj B','manoj.manager@example.com',6),
('Rekha M','rekha.manager@example.com',7),
('Imran P','imran.manager@example.com',8),
('Lakshmi V','lakshmi.manager@example.com',9),
('Vijay N','vijay.manager@example.com',10);

INSERT INTO accounts
(account_number,account_type,branch_id,manager_id,balance,opened_date) VALUES
('100000000001','SAVINGS',1,1,25000.00,'2026-10-05'),
('100000000002','CURRENT',2,2,87500.50,'2026-10-18'),
('100000000003','SALARY',3,3,42000.00,'2026-11-02'),
('100000000004','SAVINGS',4,4,15000.75,'2026-11-14'),
('100000000005','FIXED_DEPOSIT',5,5,150000.00,'2026-11-25'),
('100000000006','CURRENT',6,6,220000.00,'2026-12-01'),
('100000000007','SAVINGS',7,7,9800.00,'2026-12-06'),
('100000000008','SALARY',8,8,31500.25,'2026-12-12'),
('100000000009','SAVINGS',9,9,67000.00,'2026-12-16'),
('100000000010','CURRENT',10,10,105000.00,'2026-12-20');

INSERT INTO account_holders
(account_id,customer_id,holder_role) VALUES
(1,1,'PRIMARY'),
(2,2,'PRIMARY'),
(3,3,'PRIMARY'),
(4,4,'PRIMARY'),
(5,5,'PRIMARY'),
(6,6,'PRIMARY'),
(7,7,'PRIMARY'),
(8,8,'PRIMARY'),
(9,9,'PRIMARY'),
(10,10,'PRIMARY');

-- Verify inserted records
SELECT 'branches' AS table_name, COUNT(*) AS total FROM branches
UNION ALL
SELECT 'customers', COUNT(*) FROM customers
UNION ALL
SELECT 'relationship_managers', COUNT(*) FROM relationship_managers
UNION ALL
SELECT 'accounts', COUNT(*) FROM accounts
UNION ALL
SELECT 'account_holders', COUNT(*) FROM account_holders;
