-- Set 2: Bank Branch Accounts
-- MySQL 8.0.16+

DROP DATABASE IF EXISTS bank_branch_accounts;
CREATE DATABASE bank_branch_accounts;
USE bank_branch_accounts;

CREATE TABLE branches (
    branch_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_code VARCHAR(10) NOT NULL UNIQUE,
    branch_name VARCHAR(100) NOT NULL,
    branch_address VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(120) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE,
    address_line VARCHAR(255) NOT NULL,
    city VARCHAR(80) NOT NULL,
    postal_code VARCHAR(12) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE relationship_managers (
    manager_id INT AUTO_INCREMENT PRIMARY KEY,
    manager_name VARCHAR(120) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    branch_id INT NOT NULL,
    CONSTRAINT fk_manager_branch
        FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    account_number VARCHAR(20) NOT NULL UNIQUE,
    account_type VARCHAR(20) NOT NULL,
    branch_id INT NOT NULL,
    manager_id INT NOT NULL,
    balance DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    opened_date DATE NOT NULL,

    CONSTRAINT chk_account_type
        CHECK (account_type IN
        ('SAVINGS', 'CURRENT', 'SALARY', 'FIXED_DEPOSIT')),

    CONSTRAINT chk_account_balance
        CHECK (balance >= 0.00),

    CONSTRAINT fk_account_branch
        FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,

    CONSTRAINT fk_account_manager
        FOREIGN KEY (manager_id)
        REFERENCES relationship_managers(manager_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE account_holders (
    account_id INT NOT NULL,
    customer_id INT NOT NULL,
    holder_role VARCHAR(20) NOT NULL DEFAULT 'PRIMARY',

    CONSTRAINT pk_account_holders
        PRIMARY KEY (account_id, customer_id),

    CONSTRAINT chk_holder_role
        CHECK (holder_role IN ('PRIMARY', 'JOINT', 'NOMINEE')),

    CONSTRAINT fk_holder_account
        FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
        ON UPDATE CASCADE ON DELETE CASCADE,

    CONSTRAINT fk_holder_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
