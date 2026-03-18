-- =====================================================
-- Banking DB Data Validation Queries
-- Project: SQL Data Validation Portfolio
-- Author: [Nama Kamu]
-- Date: 2026
-- =====================================================

USE banking_db;

-- =====================================================
-- QUERY 1: Duplicate Email Validation
-- Finding: FINDING-001
-- =====================================================
SELECT 
    email,
    COUNT(*) AS total_duplicate
FROM customers
GROUP BY email
HAVING COUNT(*) > 1;

-- =====================================================
-- QUERY 2: Negative Balance Validation
-- Finding: FINDING-002
-- =====================================================
SELECT
    a.account_id,
    a.account_number,
    c.full_name,
    a.balance
FROM accounts a
JOIN customers c ON a.customer_id = c.customer_id
WHERE a.balance < 0;

-- =====================================================
-- QUERY 3: Negative Amount Transaction Validation
-- Finding: FINDING-004
-- =====================================================
SELECT
    t.transaction_id,
    a.account_number,
    c.full_name,
    t.transaction_type,
    t.amount,
    t.description,
    t.transaction_date
FROM transactions t
JOIN accounts a ON t.account_id = a.account_id
JOIN customers c ON a.customer_id = c.customer_id
WHERE t.amount < 0;

-- =====================================================
-- QUERY 4: Zero Amount Transaction Validation
-- Finding: FINDING-003, FINDING-005
-- =====================================================
SELECT
    t.transaction_id,
    a.account_number,
    c.full_name,
    t.transaction_type,
    t.amount,
    t.description,
    t.transaction_date
FROM transactions t
JOIN accounts a ON t.account_id = a.account_id
JOIN customers c ON a.customer_id = c.customer_id
WHERE t.amount = 0;

-- =====================================================
-- QUERY 5: Orphaned Records Validation
-- =====================================================
SELECT
    a.account_id,
    a.account_number,
    a.customer_id,
    a.balance
FROM accounts a
LEFT JOIN customers c ON a.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- =====================================================
-- QUERY 6: Balance Integrity Validation
-- Finding: FINDING-006, FINDING-008
-- =====================================================
SELECT
    a.account_id,
    a.account_number,
    c.full_name,
    a.balance AS balance_in_accounts,
    SUM(CASE 
        WHEN t.transaction_type = 'credit' THEN t.amount
        WHEN t.transaction_type = 'debit' THEN -t.amount
        ELSE 0
    END) AS balance_from_transactions,
    a.balance - SUM(CASE 
        WHEN t.transaction_type = 'credit' THEN t.amount
        WHEN t.transaction_type = 'debit' THEN -t.amount
        ELSE 0
    END) AS difference
FROM accounts a
JOIN customers c ON a.customer_id = c.customer_id
JOIN transactions t ON a.account_id = t.account_id
GROUP BY a.account_id, a.account_number, c.full_name, a.balance
HAVING difference != 0;

-- =====================================================
-- QUERY 7: Missing Required Data Validation
-- Finding: FINDING-007
-- =====================================================
SELECT
    customer_id,
    full_name,
    email,
    phone,
    created_at
FROM customers
WHERE phone IS NULL
   OR email IS NULL
   OR full_name IS NULL;

-- =====================================================
-- QUERY 8: Transaction Summary per Account
-- Finding: FINDING-008
-- =====================================================
SELECT
    a.account_number,
    c.full_name,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(CASE WHEN t.transaction_type = 'credit' THEN t.amount ELSE 0 END) AS total_credit,
    SUM(CASE WHEN t.transaction_type = 'debit' THEN t.amount ELSE 0 END) AS total_debit,
    SUM(CASE 
        WHEN t.transaction_type = 'credit' THEN t.amount
        WHEN t.transaction_type = 'debit' THEN -t.amount
        ELSE 0
    END) AS calculated_balance
FROM accounts a
JOIN customers c ON a.customer_id = c.customer_id
JOIN transactions t ON a.account_id = t.account_id
GROUP BY a.account_id, a.account_number, c.full_name;
```