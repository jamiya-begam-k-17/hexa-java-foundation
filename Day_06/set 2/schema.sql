CREATE DATABASE IF NOT EXISTS insurance_db;
USE insurance_db;

DROP TABLE IF EXISTS claims;
DROP TABLE IF EXISTS premiums;
DROP TABLE IF EXISTS policies;
DROP TABLE IF EXISTS agents;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

-- 1. Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    city VARCHAR(50)
);

-- 2. Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL
);

-- 3. Agents Table
CREATE TABLE agents (
    agent_id INT PRIMARY KEY,
    agent_name VARCHAR(100) NOT NULL
);

-- 4. Policies Table
CREATE TABLE policies (
    policy_id INT PRIMARY KEY,
    policy_number VARCHAR(30) UNIQUE,
    customer_id INT,
    product_id INT,
    agent_id INT,
    start_date DATE,
    expiry_date DATE,
    policy_status VARCHAR(20),

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (product_id)
        REFERENCES products(product_id),

    FOREIGN KEY (agent_id)
        REFERENCES agents(agent_id)
);

-- 5. Premiums Table
CREATE TABLE premiums (
    premium_id INT PRIMARY KEY,
    policy_id INT,
    premium_amount DECIMAL(12,2),
    payment_date DATE,

    FOREIGN KEY (policy_id)
        REFERENCES policies(policy_id)
);

-- 6. Claims Table
CREATE TABLE claims (
    claim_id INT PRIMARY KEY,
    policy_id INT,
    claim_amount DECIMAL(12,2),
    claim_date DATE,
    claim_status VARCHAR(20),

    FOREIGN KEY (policy_id)
        REFERENCES policies(policy_id)
);