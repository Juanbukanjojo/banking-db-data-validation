# 🏦 Banking Database Data Validation

SQL data validation project simulating a banking system database quality assurance process. This project demonstrates real-world data validation skills including integrity checks, constraint validation, and cross-table consistency verification.

---

## 🛠️ Tech Stack

| Tool | Purpose |
|---|---|
| MySQL | Database engine |
| DBeaver | SQL client & query execution |

---

## 📁 Project Structure
```
banking-db-data-validation/
├── validation_queries.sql    # All validation queries
├── schema.sql               # Database schema & dummy data
└── README.md
```

---

## 🗄️ Database Schema
```
customers (customer_id, full_name, email, phone, created_at)
    │
    └── accounts (account_id, customer_id, account_number, account_type, balance, created_at)
            │
            └── transactions (transaction_id, account_id, transaction_type, amount, description, transaction_date)
```

---

## 🔍 Validation Queries Overview

| Query | Validation Type | Finding |
|---|---|---|
| Query 1 | Duplicate email detection | FINDING-001 |
| Query 2 | Negative balance detection | FINDING-002 |
| Query 3 | Negative amount transaction | FINDING-004 |
| Query 4 | Zero amount transaction | FINDING-003, FINDING-005 |
| Query 5 | Orphaned records detection | None found ✅ |
| Query 6 | Balance integrity check | FINDING-006, FINDING-008 |
| Query 7 | Missing required data | FINDING-007 |
| Query 8 | Transaction summary per account | FINDING-008 |

---

## 🐛 Findings Summary

| ID | Severity | Table | Finding |
|---|---|---|---|
| FINDING-001 | High | customers | Duplicate email entry detected |
| FINDING-002 | High | accounts | Negative balance on account ACC-007-2023 |
| FINDING-003 | Medium | transactions | Zero amount on failed transaction |
| FINDING-004 | High | transactions | Negative amount on debit transaction |
| FINDING-005 | Medium | transactions | Zero amount on account opening |
| FINDING-006 | Critical | accounts vs transactions | Balance integrity mismatch on 4 accounts |
| FINDING-007 | Low | customers | Missing phone number on 1 customer |
| FINDING-008 | Critical | transactions | Incorrect balance calculation due to negative amount — efek domino dari FINDING-004 |

---

## 🔎 Key Findings Detail

### [FINDING-006] Balance Integrity Mismatch — Critical
Cross-table validation between `accounts.balance` and calculated balance from `transactions` revealed inconsistencies on 4 accounts: Budi Santoso, Siti Rahayu, Dewi Kusuma, and Reza Pratama. This indicates either missing transaction records or a bug in the balance update mechanism.

### [FINDING-008] Incorrect Balance Calculation — Critical
Negative amount on Reza Pratama's debit transaction caused a double negation effect in balance calculation:
```
Expected : 8,900,000 - 250,000 = 8,650,000
Actual   : 8,900,000 + 250,000 = 9,150,000
```
This is a direct cascade effect from FINDING-004 — one data quality issue causing another downstream bug.

---

## 💡 Lessons Learned

**1. Cascade Effect of Bad Data**
A single invalid value (negative amount in FINDING-004) caused an incorrect balance calculation (FINDING-008). Data quality issues rarely exist in isolation — always investigate downstream impact.

**2. Cross-table Validation is Essential**
Validating data within a single table is not enough. FINDING-006 was only discoverable by comparing `accounts.balance` against calculated values from `transactions` — invisible if only one table is checked.

**3. Database Constraints as First Line of Defense**
UNIQUE constraint on `email` successfully prevented duplicate data entry (FINDING-001). Proper constraint design reduces data quality issues significantly.

**4. NULL vs Zero Are Different Problems**
NULL means data is missing (FINDING-007) while zero means data exists but has no value (FINDING-003, FINDING-005) — both are data quality issues but require different fixes.

---

## 👤 Author

**Dwiputra Juan Ambadatu**
QA Engineer | [LinkedIn](https://www.linkedin.com/in/dwiputra-juan-ambadatu/) | [GitHub](https://github.com/Juanbukanjojo)