-- =====================================================
-- Banking DB Schema & Dummy Data
-- Project: SQL Data Validation Portfolio
-- Author: Dwiputra Juan Ambadatu
-- Date: 2026
-- =====================================================

-- Create Database
CREATE DATABASE IF NOT EXISTS banking_db;
USE banking_db;

-- =====================================================
-- TABLE CREATION
-- =====================================================

-- Table 1: Customers
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    created_at DATE NOT NULL
);

-- Table 2: Accounts
CREATE TABLE accounts (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    account_number VARCHAR(20) UNIQUE NOT NULL,
    account_type ENUM('savings', 'checking') NOT NULL,
    balance DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    created_at DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Table 3: Transactions
CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT NOT NULL,
    transaction_type ENUM('debit', 'credit') NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    description VARCHAR(255),
    transaction_date DATETIME NOT NULL,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

-- =====================================================
-- DUMMY DATA
-- Note: Data intentionally contains anomalies
-- for validation testing purposes
-- =====================================================

-- Insert Customers
-- Note: Linda Wijaya phone is intentionally NULL (FINDING-007)
INSERT INTO customers (full_name, email, phone, created_at) VALUES
('Budi Santoso', 'budi.santoso@email.com', '081234567890', '2023-01-15'),
('Siti Rahayu', 'siti.rahayu@email.com', '082345678901', '2023-02-20'),
('Ahmad Fauzi', 'ahmad.fauzi@email.com', '083456789012', '2023-03-10'),
('Dewi Kusuma', 'dewi.kusuma@email.com', '084567890123', '2023-04-05'),
('Reza Pratama', 'reza.pratama@email.com', '085678901234', '2023-05-12'),
('Linda Wijaya', 'linda.wijaya@email.com', NULL, '2023-06-18'),
('Hendra Gunawan', 'hendra.gunawan@email.com', '086789012345', '2023-07-22'),
('Putri Handayani', 'putri.handayani@email.com', '087890123456', '2023-09-01'),
('Agus Setiawan', 'agus.setiawan@email.com', '088901234567', '2023-09-30'),
('Maya Sari', 'maya.sari@email.com', '089012345678', '2023-10-08');

-- Insert Accounts
-- Note: ACC-007-2023 has negative balance (FINDING-002)
INSERT INTO accounts (customer_id, account_number, account_type, balance, created_at) VALUES
(1, 'ACC-001-2023', 'savings', 5000000.00, '2023-01-15'),
(2, 'ACC-002-2023', 'checking', 3500000.00, '2023-02-20'),
(3, 'ACC-003-2023', 'savings', 12000000.00, '2023-03-10'),
(4, 'ACC-004-2023', 'checking', 750000.00, '2023-04-05'),
(5, 'ACC-005-2023', 'savings', 8900000.00, '2023-05-12'),
(6, 'ACC-006-2023', 'savings', 2300000.00, '2023-06-18'),
(7, 'ACC-007-2023', 'checking', -500000.00, '2023-07-22'),
(8, 'ACC-008-2023', 'savings', 6700000.00, '2023-09-01'),
(9, 'ACC-009-2023', 'checking', 4100000.00, '2023-09-30'),
(10, 'ACC-010-2023', 'savings', 0.00, '2023-10-08');

-- Insert Transactions
-- Note: Intentional anomalies:
-- account_id 3  → zero amount failed transaction (FINDING-003)
-- account_id 5  → negative amount refund (FINDING-004)
-- account_id 10 → zero amount account opening (FINDING-005)
INSERT INTO transactions (account_id, transaction_type, amount, description, transaction_date) VALUES
(1, 'credit', 2000000.00, 'Initial deposit', '2023-01-15 09:00:00'),
(1, 'debit', 500000.00, 'ATM withdrawal', '2023-01-20 14:30:00'),
(1, 'debit', 750000.00, 'Online transfer', '2023-01-25 10:15:00'),
(2, 'credit', 3500000.00, 'Salary deposit', '2023-02-20 08:00:00'),
(2, 'debit', 1000000.00, 'Bill payment', '2023-02-25 16:45:00'),
(3, 'credit', 12000000.00, 'Business deposit', '2023-03-10 11:00:00'),
(3, 'debit', 0.00, 'Failed transaction', '2023-03-15 13:00:00'),
(4, 'debit', 500000.00, 'ATM withdrawal', '2023-04-10 15:00:00'),
(5, 'credit', 8900000.00, 'Salary deposit', '2023-05-12 09:30:00'),
(5, 'debit', -250000.00, 'Refund processed', '2023-05-20 11:00:00'),
(6, 'credit', 2300000.00, 'Initial deposit', '2023-06-18 10:00:00'),
(7, 'debit', 500000.00, 'ATM withdrawal', '2023-07-22 14:00:00'),
(8, 'credit', 6700000.00, 'Salary deposit', '2023-09-01 08:00:00'),
(9, 'credit', 4100000.00, 'Initial deposit', '2023-09-30 09:00:00'),
(10, 'credit', 0.00, 'Account opened', '2023-10-08 10:00:00');