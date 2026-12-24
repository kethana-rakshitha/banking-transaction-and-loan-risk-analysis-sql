-- ============================================================
-- PROJECT: Banking Transaction and Loan Risk Analysis
-- AUTHOR: Kethana Rakshitha
-- DATABASE: MySQL 8.4
-- DATASET: Berka Czech Financial Dataset
-- ============================================================

-- PROJECT OBJECTIVE:
-- Analyze customer demographics, account activity,
-- transaction patterns, cash flow and loan repayment risk
-- using historical banking data.

-- PROJECT WORKFLOW:
-- Phase 1: Database Creation and Data Import
-- Phase 2: Data Exploration, Cleaning and Validation
-- Phase 3: Business Analysis and Insights

-- SETUP NOTES:
-- Replace /path/to/dataset/ with the actual CSV folder path.
-- Enable LOCAL INFILE on the server and client before importing.
-- Verify CSV line endings before executing import commands.
-- Run the setup in a fresh project database.

-- ============================================================
-- PHASE 1: DATABASE CREATION AND DATA IMPORT
-- ============================================================

CREATE DATABASE IF NOT EXISTS banking_db;
USE banking_db;
SHOW TABLES;

USE banking_db;
CREATE TABLE raw_district(
    A1 INT PRIMARY KEY,
    A2 VARCHAR(100),
    A3 VARCHAR(100),
    A4 VARCHAR(30),
    A5 VARCHAR(30),
    A6 VARCHAR(30),
    A7 VARCHAR(30),
    A8 VARCHAR(30),
    A9 VARCHAR(30),
    A10 VARCHAR(30),
    A11 VARCHAR(30),
    A12 VARCHAR(30),
    A13 VARCHAR(30),
    A14 VARCHAR(30),
    A15 VARCHAR(30),
    A16 VARCHAR(30)
);

SHOW TABLES;
DESCRIBE raw_district;

SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile=ON;
SHOW VARIABLES LIKE 'local_infile';

LOAD DATA LOCAL INFILE
'/path/to/dataset/district.csv'
INTO TABLE raw_district
FIELDS TERMINATED BY ';'
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

USE banking_db;
SELECT COUNT(*) AS Total_Records
FROM raw_district;

SELECT * FROM raw_district
LIMIT 10;

CREATE TABLE raw_account(
    account_id INT PRIMARY KEY,
    district_id INT,
    frequency VARCHAR(100),
    date VARCHAR(20)
);

-- Import Account Dataset

LOAD DATA LOCAL INFILE
'/path/to/dataset/account.csv'
INTO TABLE raw_account
FIELDS TERMINATED BY ';'
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

DESC raw_account;

SELECT COUNT(*) AS Total_Records
FROM raw_account;

SELECT * FROM raw_account
LIMIT 20;

CREATE TABLE raw_client (
    client_id INT PRIMARY KEY,
    birth_number VARCHAR(20),
    district_id INT
);

-- Import Client Dataset

LOAD DATA LOCAL INFILE
'/path/to/dataset/client.csv'
INTO TABLE raw_client
FIELDS TERMINATED BY ';'
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

DESC raw_client;

SELECT COUNT(*) AS Total_Records
FROM raw_client;

SELECT * FROM raw_client
LIMIT 20;

CREATE TABLE raw_disp (
    disp_id INT PRIMARY KEY,
    client_id INT,
    account_id INT,
    type VARCHAR(30)
);

-- Import Disposition Dataset

LOAD DATA LOCAL INFILE
'/path/to/dataset/disp.csv'
INTO TABLE raw_disp
FIELDS TERMINATED BY ';'
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SELECT COUNT(*) AS Total_Records
FROM raw_disp;

SELECT * FROM raw_disp
LIMIT 20;

CREATE TABLE raw_card (
    card_id INT PRIMARY KEY,
    disp_id INT,
    type VARCHAR(30),
    issued VARCHAR(30)
);

-- Import Card Dataset

LOAD DATA LOCAL INFILE
'/path/to/dataset/card.csv'
INTO TABLE raw_card
FIELDS TERMINATED BY ';'
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SELECT COUNT(*) AS Total_Records
FROM raw_card;

SELECT * FROM raw_card
LIMIT 20;

CREATE TABLE raw_loan (
    loan_id INT PRIMARY KEY,
    account_id INT,
    date VARCHAR(20),
    amount DECIMAL(12,2),
    duration INT,
    payments DECIMAL(12,2),
    status VARCHAR(10)
);

-- Import Loan Dataset

LOAD DATA LOCAL INFILE
'/path/to/dataset/loan.csv'
INTO TABLE raw_loan
FIELDS TERMINATED BY ';'
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

SELECT COUNT(*) AS Total_Records
FROM raw_loan;

SELECT * FROM raw_loan
LIMIT 20;

CREATE TABLE raw_order (
    order_id INT PRIMARY KEY,
    account_id INT,
    bank_to VARCHAR(20),
    account_to VARCHAR(30),
    amount DECIMAL(12,2),
    k_symbol VARCHAR(50)
);

-- Import Order Dataset

LOAD DATA LOCAL INFILE
'/path/to/dataset/order.csv'
INTO TABLE raw_order
FIELDS TERMINATED BY ';'
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

SELECT COUNT(*) AS Total_Records
FROM raw_order;

SELECT * FROM raw_order
LIMIT 20;

CREATE TABLE raw_trans (
    trans_id INT PRIMARY KEY,
    account_id INT,
    date VARCHAR(20),
    type VARCHAR(50),
    operation VARCHAR(100),
    amount DECIMAL(15,2),
    balance DECIMAL(15,2),
    k_symbol VARCHAR(100),
    bank VARCHAR(20),
    account VARCHAR(30)
);

-- Import Transaction Dataset

LOAD DATA LOCAL INFILE
'/path/to/dataset/trans.csv'
INTO TABLE raw_trans
FIELDS TERMINATED BY ';'
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

DESC raw_trans;

SELECT COUNT(*) AS Total_Records
FROM raw_trans;

SELECT * FROM raw_trans
LIMIT 20;

SELECT 'District' AS Table_Name,
COUNT(*) AS Table_Records
FROM raw_district
UNION ALL
SELECT 'Account', COUNT(*) FROM raw_account
UNION ALL
SELECT 'Client', COUNT(*) FROM raw_client
UNION ALL
SELECT 'Disp', COUNT(*) FROM raw_disp
UNION ALL
SELECT 'Card', COUNT(*) FROM raw_card
UNION ALL
SELECT 'Loan', COUNT(*) FROM raw_loan
UNION ALL
SELECT 'Order', COUNT(*) FROM raw_order
UNION ALL
SELECT 'Transaction', COUNT(*) FROM raw_trans;

SELECT COUNT(*) AS Total_Records
FROM banking_db.raw_disp;

SELECT * FROM raw_district LIMIT 10;
SELECT * FROM raw_account LIMIT 10;
SELECT * FROM raw_client LIMIT 10;
SELECT * FROM raw_disp LIMIT 10;
SELECT * FROM raw_card LIMIT 10;
SELECT * FROM raw_loan LIMIT 10;
SELECT * FROM raw_order LIMIT 10;
SELECT * FROM raw_trans LIMIT 10;

SET GLOBAL local_infile=OFF;

-- ============================================================
-- PHASE 2: DATA EXPLORATION, CLEANING AND VALIDATION
-- ============================================================

-- 2.1 Understanding Table Structures

USE banking_db;

DESC raw_district;
DESC raw_account;
DESC raw_client;
DESC raw_disp;
DESC raw_card;
DESC raw_loan;
DESC raw_order;
DESC raw_trans;

SELECT 
a.account_id,
a.district_id,
d.A2 AS district_name,
d.A3 AS region
FROM raw_account a
INNER JOIN raw_district d
ON a.district_id=d.A1
LIMIT 10;

-- 2.3 Checking Missing and Blank Values

-- Account Table

SELECT 
COUNT(*) AS Total_Records,
COUNT(*) - COUNT(account_id) AS missing_account_id,
COUNT(*) - COUNT(district_id) AS missing_district_id,
COUNT(*) - COUNT(frequency) AS missing_frequency,
COUNT(*) - COUNT(date) AS missing_date
FROM raw_account;

SELECT
    SUM(CASE
        WHEN TRIM(frequency) = '' THEN 1
        ELSE 0
    END) AS blank_frequency,

    SUM(CASE
        WHEN TRIM(date) = '' THEN 1
        ELSE 0
    END) AS blank_date
FROM raw_account;

-- Client Table - NULL Values

SELECT
    COUNT(*) AS total_records,
    COUNT(*) - COUNT(client_id) AS missing_client_id,
    COUNT(*) - COUNT(birth_number) AS missing_birth_number,
    COUNT(*) - COUNT(district_id) AS missing_district_id
FROM raw_client;

-- Client Table - Blank Values

SELECT
    SUM(CASE
        WHEN TRIM(birth_number) = '' THEN 1
        ELSE 0
    END) AS blank_birth_number
FROM raw_client;

-- Disposition Table - NULL Values

SELECT
    COUNT(*) AS total_records,
    COUNT(*) - COUNT(disp_id) AS missing_disp_id,
    COUNT(*) - COUNT(client_id) AS missing_client_id,
    COUNT(*) - COUNT(account_id) AS missing_account_id,
    COUNT(*) - COUNT(type) AS missing_type
FROM raw_disp;

-- Disposition Table - Blank Values

SELECT
    SUM(CASE
        WHEN TRIM(type) = '' THEN 1
        ELSE 0
    END) AS blank_type
FROM raw_disp;

-- Card Table - NULL Values

SELECT
    COUNT(*) AS total_records,
    COUNT(*) - COUNT(card_id) AS missing_card_id,
    COUNT(*) - COUNT(disp_id) AS missing_disp_id,
    COUNT(*) - COUNT(type) AS missing_type,
    COUNT(*) - COUNT(issued) AS missing_issued
FROM raw_card;

-- Card Table - Blank Values

SELECT
    SUM(CASE
        WHEN TRIM(type) = '' THEN 1
        ELSE 0
    END) AS blank_type,

    SUM(CASE
        WHEN TRIM(issued) = '' THEN 1
        ELSE 0
    END) AS blank_issued
FROM raw_card;

-- Loan Table - NULL Values

SELECT
    COUNT(*) AS total_records,
    COUNT(*) - COUNT(loan_id) AS missing_loan_id,
    COUNT(*) - COUNT(account_id) AS missing_account_id,
    COUNT(*) - COUNT(date) AS missing_date,
    COUNT(*) - COUNT(amount) AS missing_amount,
    COUNT(*) - COUNT(duration) AS missing_duration,
    COUNT(*) - COUNT(payments) AS missing_payments,
    COUNT(*) - COUNT(status) AS missing_status
FROM raw_loan;

-- Loan Table - Blank Values

SELECT
    SUM(CASE
        WHEN TRIM(date) = '' THEN 1
        ELSE 0
    END) AS blank_date,

    SUM(CASE
        WHEN TRIM(status) = '' THEN 1
        ELSE 0
    END) AS blank_status
FROM raw_loan;

-- Order Table - NULL Values

SELECT
    COUNT(*) AS total_records,
    COUNT(*) - COUNT(order_id) AS missing_order_id,
    COUNT(*) - COUNT(account_id) AS missing_account_id,
    COUNT(*) - COUNT(bank_to) AS missing_bank_to,
    COUNT(*) - COUNT(account_to) AS missing_account_to,
    COUNT(*) - COUNT(amount) AS missing_amount,
    COUNT(*) - COUNT(k_symbol) AS missing_k_symbol
FROM raw_order;

-- Order Table - Blank Values

SELECT
    SUM(CASE
        WHEN TRIM(bank_to) = '' THEN 1
        ELSE 0
    END) AS blank_bank_to,

    SUM(CASE
        WHEN TRIM(account_to) = '' THEN 1
        ELSE 0
    END) AS blank_account_to,

    SUM(CASE
        WHEN TRIM(k_symbol) = '' THEN 1
        ELSE 0
    END) AS blank_k_symbol
FROM raw_order;

-- Transaction Table - NULL Values

SELECT
    COUNT(*) AS total_records,
    COUNT(*) - COUNT(trans_id) AS missing_trans_id,
    COUNT(*) - COUNT(account_id) AS missing_account_id,
    COUNT(*) - COUNT(date) AS missing_date,
    COUNT(*) - COUNT(type) AS missing_type,
    COUNT(*) - COUNT(operation) AS missing_operation,
    COUNT(*) - COUNT(amount) AS missing_amount,
    COUNT(*) - COUNT(balance) AS missing_balance,
    COUNT(*) - COUNT(k_symbol) AS missing_k_symbol,
    COUNT(*) - COUNT(bank) AS missing_bank,
    COUNT(*) - COUNT(account) AS missing_account
FROM raw_trans;

-- Transaction Table - Blank Values

SELECT
    SUM(CASE
        WHEN TRIM(date) = '' THEN 1
        ELSE 0
    END) AS blank_date,

    SUM(CASE
        WHEN TRIM(type) = '' THEN 1
        ELSE 0
    END) AS blank_type,

    SUM(CASE
        WHEN TRIM(operation) = '' THEN 1
        ELSE 0
    END) AS blank_operation,

    SUM(CASE
        WHEN TRIM(k_symbol) = '' THEN 1
        ELSE 0
    END) AS blank_k_symbol,

    SUM(CASE
        WHEN TRIM(bank) = '' THEN 1
        ELSE 0
    END) AS blank_bank,

    SUM(CASE
        WHEN TRIM(account) = '' THEN 1
        ELSE 0
    END) AS blank_account
FROM raw_trans;

-- District Table - NULL Values

SELECT
    COUNT(*) AS total_records,
    COUNT(*) - COUNT(A1) AS missing_A1,
    COUNT(*) - COUNT(A2) AS missing_A2,
    COUNT(*) - COUNT(A3) AS missing_A3,
    COUNT(*) - COUNT(A4) AS missing_A4,
    COUNT(*) - COUNT(A5) AS missing_A5,
    COUNT(*) - COUNT(A6) AS missing_A6,
    COUNT(*) - COUNT(A7) AS missing_A7,
    COUNT(*) - COUNT(A8) AS missing_A8,
    COUNT(*) - COUNT(A9) AS missing_A9,
    COUNT(*) - COUNT(A10) AS missing_A10,
    COUNT(*) - COUNT(A11) AS missing_A11,
    COUNT(*) - COUNT(A12) AS missing_A12,
    COUNT(*) - COUNT(A13) AS missing_A13,
    COUNT(*) - COUNT(A14) AS missing_A14,
    COUNT(*) - COUNT(A15) AS missing_A15,
    COUNT(*) - COUNT(A16) AS missing_A16
FROM raw_district;

-- District Table - Blank Values

SELECT
    SUM(CASE WHEN TRIM(A2) = '' THEN 1 ELSE 0 END) AS blank_A2,
    SUM(CASE WHEN TRIM(A3) = '' THEN 1 ELSE 0 END) AS blank_A3,
    SUM(CASE WHEN TRIM(A4) = '' THEN 1 ELSE 0 END) AS blank_A4,
    SUM(CASE WHEN TRIM(A5) = '' THEN 1 ELSE 0 END) AS blank_A5,
    SUM(CASE WHEN TRIM(A6) = '' THEN 1 ELSE 0 END) AS blank_A6,
    SUM(CASE WHEN TRIM(A7) = '' THEN 1 ELSE 0 END) AS blank_A7,
    SUM(CASE WHEN TRIM(A8) = '' THEN 1 ELSE 0 END) AS blank_A8,
    SUM(CASE WHEN TRIM(A9) = '' THEN 1 ELSE 0 END) AS blank_A9,
    SUM(CASE WHEN TRIM(A10) = '' THEN 1 ELSE 0 END) AS blank_A10,
    SUM(CASE WHEN TRIM(A11) = '' THEN 1 ELSE 0 END) AS blank_A11,
    SUM(CASE WHEN TRIM(A12) = '' THEN 1 ELSE 0 END) AS blank_A12,
    SUM(CASE WHEN TRIM(A13) = '' THEN 1 ELSE 0 END) AS blank_A13,
    SUM(CASE WHEN TRIM(A14) = '' THEN 1 ELSE 0 END) AS blank_A14,
    SUM(CASE WHEN TRIM(A15) = '' THEN 1 ELSE 0 END) AS blank_A15,
    SUM(CASE WHEN TRIM(A16) = '' THEN 1 ELSE 0 END) AS blank_A16
FROM raw_district;

-- District Table - Special Missing Values

SELECT
    SUM(CASE WHEN TRIM(A12) = '?' THEN 1 ELSE 0 END) AS unknown_A12,
    SUM(CASE WHEN TRIM(A15) = '?' THEN 1 ELSE 0 END) AS unknown_A15
FROM raw_district;

-- 2.4 Checking Duplicate Records

SELECT 'District' AS table_name,
    COUNT(*) - COUNT(DISTINCT A1) AS duplicate_ids
FROM raw_district

UNION ALL

SELECT 'Account',
    COUNT(*) - COUNT(DISTINCT account_id)
FROM raw_account

UNION ALL

SELECT 'Client',
    COUNT(*) - COUNT(DISTINCT client_id)
FROM raw_client

UNION ALL

SELECT 'Disposition',
    COUNT(*) - COUNT(DISTINCT disp_id)
FROM raw_disp

UNION ALL

SELECT 'Card',
    COUNT(*) - COUNT(DISTINCT card_id)
FROM raw_card

UNION ALL

SELECT 'Loan',
    COUNT(*) - COUNT(DISTINCT loan_id)
FROM raw_loan

UNION ALL

SELECT 'Order',
    COUNT(*) - COUNT(DISTINCT order_id)
FROM raw_order

UNION ALL

SELECT 'Transaction',
    COUNT(*) - COUNT(DISTINCT trans_id)
FROM raw_trans;

-- Checking Duplicate Customer-Account Relationships

SELECT client_id, account_id, type,
COUNT(*) AS record_count
FROM raw_disp
GROUP BY client_id, account_id, type
HAVING COUNT(*)>1;

-- Checking Potential Duplicate Transactions

SELECT
    account_id,
    date,
    type,
    operation,
    amount,
    balance,
    k_symbol,
    bank,
    account,
    COUNT(*) AS record_count
FROM raw_trans
GROUP BY
    account_id,
    date,
    type,
    operation,
    amount,
    balance,
    k_symbol,
    bank,
    account
HAVING COUNT(*)>1
ORDER BY record_count DESC;

-- Investigating Potential Duplicate Transactions

SELECT * FROM raw_trans
WHERE account_id=9051
AND date='980228'
AND amount=0
AND balance=1367.10
AND k_symbol='UROK'
ORDER BY trans_id;

-- Finding:
-- Two potential duplicate transactions identified.
-- Transaction IDs: 3456218 and 3507085.
-- Both are zero-amount interest-related entries.
-- Decision: Retain both records because duplication
-- cannot be confirmed.

-- Checking Potential Duplicate Loans

SELECT 
    account_id,
    date,
    amount,
    duration,
    payments,
    status,
    COUNT(*) AS record_count
FROM raw_loan
GROUP BY account_id,
    date,
    amount,
    duration,
    payments,
    status
HAVING COUNT(*)>1
ORDER BY record_count DESC;    

-- Checking Potential Duplicate Orders

SELECT 
    account_id,
    bank_to,
    account_to,
    amount,
    k_symbol,
    COUNT(*) AS record_count
FROM raw_order
GROUP BY
    account_id,
    bank_to,
    account_to,
    amount,
    k_symbol 
HAVING COUNT(*)>1
ORDER BY record_count DESC;   

-- Checking Potential Duplicate Cards

SELECT
   disp_id,
   type,
   issued,
   COUNT(*) AS record_count
FROM raw_card
GROUP BY
   disp_id,
   type,
   issued
HAVING COUNT(*)>1
ORDER BY record_count DESC;   

-- Checking Potential Duplicate Districts

SELECT
   A2 AS district_name,
   A3 AS region,
   COUNT(*) AS record_count
FROM raw_district
GROUP BY   
   A2,
   A3
HAVING COUNT(*) >1
ORDER BY record_count DESC; 

-- 2.5 Data Consistency Validation

-- Account and District Relationship

SELECT 
    a.account_id,
    a.district_id
FROM raw_account AS a
LEFT JOIN raw_district AS d
ON a.district_id = d.A1
WHERE d.A1 IS NULL;

-- Client and District Relationship

SELECT
    c.client_id,
    c.district_id
FROM raw_client AS c
LEFT JOIN raw_district AS d
ON c.district_id = d.A1
WHERE d.A1 IS NULL;

-- Disposition and Client Relationship

SELECT
    dp.disp_id,
    dp.client_id
FROM raw_disp AS dp
LEFT JOIN raw_client AS c
ON dp.client_id = c.client_id
WHERE c.client_id IS NULL;

-- Disposition and Account Relationship

SELECT
   dp.disp_id,
   dp.account_id
FROM raw_disp AS dp
LEFT JOIN raw_account AS a
ON dp.account_id = a.account_id   
WHERE a.account_id IS NULL;

-- Card and Disposition Relationship

SELECT
    cd.card_id,
    cd.disp_id
FROM raw_card AS cd
LEFT JOIN raw_disp AS dp
    ON cd.disp_id = dp.disp_id
WHERE dp.disp_id IS NULL;

-- Loan and Account Relationship

SELECT
    l.loan_id,
    l.account_id
FROM raw_loan AS l
LEFT JOIN raw_account AS a
    ON l.account_id = a.account_id
WHERE a.account_id IS NULL;

-- Order and Account Relationship

SELECT
    o.order_id,
    o.account_id
FROM raw_order AS o
LEFT JOIN raw_account AS a
    ON o.account_id = a.account_id
WHERE a.account_id IS NULL;

-- Transaction and Account Relationship

SELECT
    t.trans_id,
    t.account_id
FROM raw_trans AS t
LEFT JOIN raw_account AS a
    ON t.account_id = a.account_id
WHERE a.account_id IS NULL;


-- Numerical Validity - Loan Table

SELECT
   loan_id,
   account_id,
   amount,
   duration,
   payments
FROM raw_loan
WHERE amount <=0
      OR duration<=0
      OR payments<=0;   

SELECT
   order_id,
   account_id,
   amount
FROM raw_order
WHERE amount<=0;   

-- Numerical Validity - Transaction Table

SELECT
    SUM(CASE WHEN amount < 0 THEN 1 ELSE 0 END)
        AS negative_amounts,
    SUM(CASE WHEN amount = 0 THEN 1 ELSE 0 END)
        AS zero_amounts,
    SUM(CASE WHEN balance < 0 THEN 1 ELSE 0 END)
        AS negative_balances
FROM raw_trans;

-- Investigating Zero Amount Transactions

SELECT
   trans_id,
   account_id,
   date,
   type,
   operation,
   amount,
   balance,
   k_symbol
FROM raw_trans
WHERE amount = 0
ORDER BY account_id, date; 
  
-- Investigating Negative Balances

SELECT
   COUNT(*) AS negative_balance_records,
   COUNT( DISTINCT account_id ) AS affected_accounts,
   MIN(balance) AS lowest_balance,
   MAX(balance) AS highest_negative_balance,
   ROUND(AVG(balance),2 ) AS average_negative_balance
FROM raw_trans
WHERE balance<0;

-- Transaction Numerical Validation Findings:
-- No negative transaction amounts found.
-- 14 zero-value interest-related transactions found.
-- 2999 negative balance records across 288 accounts.
-- Zero amounts and negative balances are retained
-- as there is insufficient evidence of data errors.

-- Numerical Validity - District Population

SELECT
    A1 AS district_id,
    A2 AS district_name,
    A4 AS population
FROM raw_district
WHERE A4 IS NULL
    OR TRIM(A4) NOT REGEXP '^[0-9]+$'
    OR TRIM(A4) REGEXP '^0+$';

-- Numerical Validity - Unemployment Rates

SELECT
    A1 AS district_id,
    A2 AS district_name,
    A12 AS unemployment_1995,
    A13 AS unemployment_1996
FROM raw_district
WHERE
    CASE
        WHEN TRIM(A12) REGEXP '^[0-9]+([.][0-9]+)?$'
        THEN CAST(A12 AS DECIMAL(10,2)) > 100
        ELSE TRUE
    END
    OR
    CASE
        WHEN TRIM(A13) REGEXP '^[0-9]+([.][0-9]+)?$'
        THEN CAST(A13 AS DECIMAL(10,2)) > 100
        ELSE TRUE
    END;  

-- Numerical Validity - District Crime Counts

SELECT
    A1 AS district_id,
    A2 AS district_name,
    A15 AS crimes_1995,
    A16 AS crimes_1996
FROM raw_district
WHERE A15 IS NULL
    OR A16 IS NULL
    OR TRIM(A15) NOT REGEXP '^[0-9]+$'
    OR TRIM(A16) NOT REGEXP '^[0-9]+$';    

-- District Numerical Validation Findings:
-- All population values passed validation.
-- District 69 (Jesenik) has missing values in:
-- A12 - Unemployment rate in 1995.
-- A15 - Crime count in 1995.
-- Replace '?' with NULL in the cleaned table.
-- Retain the original district record.

-- Categorical Validity - Account

SELECT frequency, COUNT(*) AS total_records
FROM raw_account
GROUP BY frequency;

-- Categorical Validity - Disposition

SELECT type, COUNT(*) AS total_records
FROM raw_disp
GROUP BY type;

-- Categorical Validity - Card

SELECT type, COUNT(*) AS total_records
FROM raw_card
GROUP BY type;

-- Categorical Validity - Loan

SELECT status, COUNT(*) AS total_records
FROM raw_loan
GROUP BY status;

-- Categorical Validity - Order

SELECT k_symbol, COUNT(*) AS total_records
FROM raw_order
GROUP BY k_symbol;

-- Categorical Validity - Transaction Type

SELECT type, COUNT(*) AS total_records
FROM raw_trans
GROUP BY type;

-- Categorical Validity - Transaction Operation

SELECT operation, COUNT(*) AS total_records
FROM raw_trans
GROUP BY operation;

-- Categorical Validity - Transaction Purpose

SELECT k_symbol, COUNT(*) AS total_records
FROM raw_trans
GROUP BY k_symbol;

-- Categorical Validity - District Region

SELECT A3 AS region, COUNT(*) AS total_records
FROM raw_district
GROUP BY A3;

-- Investigating Blank Transaction Categories

SELECT
    HEX(k_symbol) AS hexadecimal_value,
    LENGTH(k_symbol) AS byte_length,
    COUNT(*) AS total_records
FROM raw_trans
WHERE k_symbol IS NULL
    OR k_symbol REGEXP '^[[:space:]]*$'
GROUP BY HEX(k_symbol), LENGTH(k_symbol);

-- Date Format Validation

SELECT
    'Account' AS table_name,
    COUNT(*) AS invalid_dates
FROM raw_account
WHERE date IS NULL
    OR TRIM(date) NOT REGEXP '^[0-9]{6}$'

UNION ALL

SELECT
    'Loan',
    COUNT(*)
FROM raw_loan
WHERE date IS NULL
    OR TRIM(date) NOT REGEXP '^[0-9]{6}$'

UNION ALL

SELECT
    'Transaction',
    COUNT(*)
FROM raw_trans
WHERE date IS NULL
    OR TRIM(date) NOT REGEXP '^[0-9]{6}$';

-- Inspect Card Issuance Date

SELECT card_id, issued
FROM raw_card
LIMIT 10;

-- Inspect Client Birth Number

SELECT client_id, birth_number
FROM raw_client
LIMIT 10;

-- Preview Date Conversion

SELECT
    account_id,
    date AS original_date,
    STR_TO_DATE(
        CONCAT('19', TRIM(date)),
        '%Y%m%d'
    ) AS converted_date
FROM raw_account
LIMIT 10;    

-- Calendar Date Validation

WITH all_dates AS (
    SELECT 'Account' AS source_table,
           TRIM(date) AS date_value
    FROM raw_account

    UNION ALL

    SELECT 'Loan', TRIM(date)
    FROM raw_loan

    UNION ALL

    SELECT 'Transaction', TRIM(date)
    FROM raw_trans

    UNION ALL

    SELECT 'Card',
        CASE
            WHEN TRIM(issued) REGEXP
                '^[0-9]{6} [0-9]{2}:[0-9]{2}:[0-9]{2}$'
            THEN LEFT(TRIM(issued), 6)
        END
    FROM raw_card

    UNION ALL

    SELECT 'Client',
        CASE
            WHEN TRIM(birth_number) REGEXP '^[0-9]{6}$'
            THEN
                CASE
                    WHEN SUBSTRING(birth_number, 3, 2)
                         BETWEEN '51' AND '62'
                    THEN CONCAT(
                        LEFT(birth_number, 2),
                        LPAD(
                            CAST(SUBSTRING(birth_number, 3, 2)
                            AS UNSIGNED) - 50, 2, '0'
                        ),
                        RIGHT(birth_number, 2)
                    )
                    ELSE TRIM(birth_number)
                END
        END
    FROM raw_client
)

SELECT
    source_table,
    SUM(
        CASE
            WHEN date_value IS NULL THEN 1
            WHEN date_value NOT REGEXP '^[0-9]{6}$' THEN 1
            WHEN SUBSTRING(date_value, 3, 2)
                 NOT BETWEEN '01' AND '12' THEN 1
            WHEN RIGHT(date_value, 2) NOT BETWEEN '01'
                 AND DATE_FORMAT(
                     LAST_DAY(CONCAT(
                         '19', LEFT(date_value, 2), '-',
                         SUBSTRING(date_value, 3, 2), '-01'
                     )), '%d'
                 ) THEN 1
            ELSE 0
        END
    ) AS invalid_dates
FROM all_dates
GROUP BY source_table;

-- Investigating Account Dates

SELECT
    account_id,
    date AS original_date,
    LEFT(TRIM(date), 2) AS year_part,
    SUBSTRING(TRIM(date), 3, 2) AS month_part,
    RIGHT(TRIM(date), 2) AS day_part,
    DAY(
        LAST_DAY(
            CONCAT(
                '19', LEFT(TRIM(date), 2), '-',
                SUBSTRING(TRIM(date), 3, 2), '-01'
            )
        )
    ) AS maximum_valid_day
FROM raw_account
LIMIT 20;

-- Revalidate Account Calendar Dates

SELECT
    COUNT(*) AS invalid_dates
FROM raw_account
WHERE CAST(RIGHT(TRIM(date), 2) AS UNSIGNED)
    NOT BETWEEN 1 AND DAY(
        LAST_DAY(
            CONCAT(
                '19', LEFT(TRIM(date), 2), '-',
                SUBSTRING(TRIM(date), 3, 2), '-01'
            )
        )
    );

SELECT
    account_id,
    date AS original_date,
    HEX(date) AS hexadecimal_value,
    LENGTH(date) AS byte_length,
    CAST(RIGHT(TRIM(date), 2) AS UNSIGNED)
        AS actual_day,
    DAY(
        LAST_DAY(
            CONCAT(
                '19', LEFT(TRIM(date), 2), '-',
                SUBSTRING(TRIM(date), 3, 2), '-01'
            )
        )
    ) AS maximum_valid_day
FROM raw_account
WHERE CAST(RIGHT(TRIM(date), 2) AS UNSIGNED)
    NOT BETWEEN 1 AND DAY(
        LAST_DAY(
            CONCAT(
                '19', LEFT(TRIM(date), 2), '-',
                SUBSTRING(TRIM(date), 3, 2), '-01'
            )
        )
    )
LIMIT 20; 

-- Detect Hidden Carriage Returns

SELECT
    COUNT(*) AS affected_records
FROM raw_account
WHERE RIGHT(date, 1) = CHAR(13);

-- Remove Hidden Characters - Preview

SELECT
    account_id,
    date AS original_date,
    TRIM(REPLACE(date, CHAR(13), '')) AS cleaned_date,
    LENGTH(date) AS original_length,
    LENGTH(TRIM(REPLACE(date, CHAR(13), '')))
        AS cleaned_length
FROM raw_account
LIMIT 10;

-- Final Account Date Validation

WITH cleaned_dates AS (
    SELECT
        account_id,
        TRIM(REPLACE(date, CHAR(13), '')) AS clean_date
    FROM raw_account
)

SELECT COUNT(*) AS invalid_dates
FROM cleaned_dates
WHERE CASE
    WHEN clean_date IS NULL THEN 1
    WHEN clean_date NOT REGEXP '^[0-9]{6}$' THEN 1
    WHEN SUBSTRING(clean_date, 3, 2)
        NOT BETWEEN '01' AND '12' THEN 1
    WHEN CAST(RIGHT(clean_date, 2) AS UNSIGNED)
        NOT BETWEEN 1 AND DAY(
            LAST_DAY(
                CONCAT(
                    '19', LEFT(clean_date, 2), '-',
                    SUBSTRING(clean_date, 3, 2), '-01'
                )
            )
        ) THEN 1
    ELSE 0
END = 1;

-- Create Clean Account Table

CREATE TABLE clean_account AS
SELECT
    account_id,
    district_id,
    CASE TRIM(frequency)
        WHEN 'POPLATEK MESICNE' THEN 'Monthly'
        WHEN 'POPLATEK TYDNE' THEN 'Weekly'
        WHEN 'POPLATEK PO OBRATU' THEN 'After Transaction'
        ELSE 'Unknown'
    END AS statement_frequency,
    STR_TO_DATE(
        CONCAT(
            '19',
            TRIM(REPLACE(date, CHAR(13), ''))
        ),
        '%Y%m%d'
    ) AS account_open_date
FROM raw_account;

SELECT *
FROM clean_account
LIMIT 10;

-- Create Clean Client Table

CREATE TABLE clean_client AS
SELECT
    client_id,
    district_id,
    CASE
        WHEN SUBSTRING(birth_number, 3, 2) 
             BETWEEN '51' AND '62'
        THEN 'Female'
        WHEN SUBSTRING(birth_number, 3, 2)
             BETWEEN '01' AND '12'
        THEN 'Male'
        ELSE 'Unknown'
    END AS gender,
    STR_TO_DATE(
        CONCAT(
            '19',
            LEFT(birth_number, 2),
            LPAD(
                CASE
                    WHEN SUBSTRING(birth_number, 3, 2) 
                         BETWEEN '51' AND '62'
                    THEN SUBSTRING(birth_number, 3, 2) - 50
                    ELSE SUBSTRING(birth_number, 3, 2)
                END,
                2, '0'
            ),
            SUBSTRING(birth_number, 5, 2)
        ),
        '%Y%m%d'
    ) AS birth_date
FROM raw_client;

SELECT *
FROM clean_client
LIMIT 10;

-- Create Clean Disposition Table

CREATE TABLE clean_disp AS
SELECT
    disp_id,
    client_id,
    account_id,
    CASE
        WHEN TRIM(REPLACE(type, CHAR(13), ''))
             = 'OWNER'
        THEN 'Owner'
        WHEN TRIM(REPLACE(type, CHAR(13), ''))
             = 'DISPONENT'
        THEN 'Authorized User'
        ELSE 'Unknown'
    END AS relationship_type
FROM raw_disp;

SELECT *
FROM clean_disp
LIMIT 10;

-- Create Clean Card Table

CREATE TABLE clean_card AS
SELECT
    card_id,
    disp_id,
    CASE
        WHEN TRIM(type) = 'gold' THEN 'Gold'
        WHEN TRIM(type) = 'classic' THEN 'Classic'
        WHEN TRIM(type) = 'junior' THEN 'Junior'
        ELSE 'Unknown'
    END AS card_type,
    STR_TO_DATE(
        CONCAT('19', LEFT(TRIM(issued), 6)),
        '%Y%m%d'
    ) AS card_issue_date
FROM raw_card;

SELECT *
FROM clean_card
LIMIT 10;

-- Create Clean Loan Table

CREATE TABLE clean_loan AS
SELECT
    loan_id,
    account_id,
    STR_TO_DATE(
        CONCAT('19', TRIM(REPLACE(date, CHAR(13), ''))),
        '%Y%m%d'
    ) AS loan_date,
    amount AS loan_amount,
    duration AS duration_months,
    payments AS monthly_payment,
    CASE
        WHEN TRIM(REPLACE(status, CHAR(13), '')) = 'A'
        THEN 'Completed - Paid'
        WHEN TRIM(REPLACE(status, CHAR(13), '')) = 'B'
        THEN 'Completed - Unpaid'
        WHEN TRIM(REPLACE(status, CHAR(13), '')) = 'C'
        THEN 'Ongoing - On Track'
        WHEN TRIM(REPLACE(status, CHAR(13), '')) = 'D'
        THEN 'Ongoing - Overdue'
        ELSE 'Unknown'
    END AS loan_status
FROM raw_loan;

SELECT *
FROM clean_loan
LIMIT 10;

SELECT
    r.loan_id,
    r.status AS original_status,
    c.loan_status AS cleaned_status
FROM raw_loan AS r
JOIN clean_loan AS c
    ON r.loan_id = c.loan_id
LIMIT 10;

-- Creating Clean Order Table

CREATE TABLE clean_order AS
SELECT
    order_id,
    account_id,
    TRIM(bank_to) AS destination_bank,
    TRIM(account_to) AS destination_account,
    amount AS payment_amount,
    CASE
        WHEN TRIM(REPLACE(k_symbol, CHAR(13), ''))
            = 'POJISTNE' THEN 'Insurance'
        WHEN TRIM(REPLACE(k_symbol, CHAR(13), ''))
            = 'SIPO' THEN 'Household Payments'
        WHEN TRIM(REPLACE(k_symbol, CHAR(13), ''))
            = 'LEASING' THEN 'Leasing'
        WHEN TRIM(REPLACE(k_symbol, CHAR(13), ''))
            = 'UVER' THEN 'Loan Payment'
        WHEN k_symbol IS NULL
            OR TRIM(REPLACE(k_symbol, CHAR(13), ''))
            = '' THEN 'Unspecified'
        ELSE 'Unknown'
    END AS payment_category
FROM raw_order;

SELECT *
FROM clean_order
LIMIT 10;

-- Creating Clean Transaction Table

CREATE TABLE clean_trans AS
SELECT
    trans_id AS transaction_id,
    account_id,

    STR_TO_DATE(
        CONCAT('19', TRIM(date)),
        '%Y%m%d'
    ) AS transaction_date,

    CASE TRIM(type)
        WHEN 'PRIJEM' THEN 'Credit'
        WHEN 'VYDAJ' THEN 'Debit'
        WHEN 'VYBER' THEN 'Withdrawal'
        ELSE 'Unknown'
    END AS transaction_type,

    CASE TRIM(operation)
        WHEN 'VKLAD' THEN 'Cash Deposit'
        WHEN 'VYBER' THEN 'Cash Withdrawal'
        WHEN 'PREVOD Z UCTU' THEN 'Incoming Transfer'
        WHEN 'PREVOD NA UCET' THEN 'Outgoing Transfer'
        WHEN 'VYBER KARTOU' THEN 'Card Withdrawal'
        WHEN '' THEN 'Unspecified'
        ELSE 'Unknown'
    END AS operation_type,

    amount AS transaction_amount,
    balance AS account_balance,

    CASE
        WHEN k_symbol IS NULL
            OR TRIM(k_symbol) = ''
            THEN 'Unspecified'
        WHEN TRIM(k_symbol) = 'POJISTNE'
            THEN 'Insurance'
        WHEN TRIM(k_symbol) = 'SLUZBY'
            THEN 'Service Charges'
        WHEN TRIM(k_symbol) = 'UROK'
            THEN 'Interest'
        WHEN TRIM(k_symbol) = 'SANKC. UROK'
            THEN 'Penalty Interest'
        WHEN TRIM(k_symbol) = 'SIPO'
            THEN 'Household Payments'
        WHEN TRIM(k_symbol) = 'DUCHOD'
            THEN 'Pension'
        WHEN TRIM(k_symbol) = 'UVER'
            THEN 'Loan Payment'
        ELSE 'Unknown'
    END AS transaction_category,

    NULLIF(TRIM(bank), '') AS counterparty_bank,

    NULLIF(
        TRIM(REPLACE(account, CHAR(13), '')),
        ''
    ) AS counterparty_account

FROM raw_trans;

SELECT *
FROM clean_trans
LIMIT 10;

-- Creating Clean District Table

CREATE TABLE clean_district AS
SELECT
    A1 AS district_id,
    TRIM(A2) AS district_name,
    TRIM(A3) AS region,

    CAST(A4 AS UNSIGNED) AS population,
    CAST(A5 AS UNSIGNED) AS municipalities_under_500,
    CAST(A6 AS UNSIGNED) AS municipalities_500_to_1999,
    CAST(A7 AS UNSIGNED) AS municipalities_2000_to_9999,
    CAST(A8 AS UNSIGNED) AS municipalities_10000_plus,
    CAST(A9 AS UNSIGNED) AS number_of_cities,

    CAST(A10 AS DECIMAL(5,2)) AS urban_population_pct,
    CAST(A11 AS DECIMAL(12,2)) AS average_salary,

    CAST(NULLIF(TRIM(A12), '?')
        AS DECIMAL(5,2)) AS unemployment_rate_1995,

    CAST(A13 AS DECIMAL(5,2)) AS unemployment_rate_1996,

    CAST(A14 AS UNSIGNED) AS entrepreneurs_per_1000,

    CAST(NULLIF(TRIM(A15), '?')
        AS UNSIGNED) AS crimes_1995,

    CAST(TRIM(REPLACE(A16, CHAR(13), ''))
        AS UNSIGNED) AS crimes_1996

FROM raw_district;

SELECT *
FROM clean_district
LIMIT 10;

-- Raw vs Clean Table Row Count Validation

SELECT
    'Account' AS table_name,
    (SELECT COUNT(*) FROM raw_account) AS raw_count,
    (SELECT COUNT(*) FROM clean_account) AS clean_count

UNION ALL

SELECT 'Client',
    (SELECT COUNT(*) FROM raw_client),
    (SELECT COUNT(*) FROM clean_client)

UNION ALL

SELECT 'Disposition',
    (SELECT COUNT(*) FROM raw_disp),
    (SELECT COUNT(*) FROM clean_disp)

UNION ALL

SELECT 'Card',
    (SELECT COUNT(*) FROM raw_card),
    (SELECT COUNT(*) FROM clean_card)

UNION ALL

SELECT 'Loan',
    (SELECT COUNT(*) FROM raw_loan),
    (SELECT COUNT(*) FROM clean_loan)

UNION ALL

SELECT 'Order',
    (SELECT COUNT(*) FROM raw_order),
    (SELECT COUNT(*) FROM clean_order)

UNION ALL

SELECT 'Transaction',
    (SELECT COUNT(*) FROM raw_trans),
    (SELECT COUNT(*) FROM clean_trans)

UNION ALL

SELECT 'District',
    (SELECT COUNT(*) FROM raw_district),
    (SELECT COUNT(*) FROM clean_district);

-- Clean Table Primary Key Validation

SELECT
    'Account' AS table_name,
    COUNT(*) - COUNT(DISTINCT account_id)
        AS invalid_keys
FROM clean_account

UNION ALL

SELECT 'Client',
    COUNT(*) - COUNT(DISTINCT client_id)
FROM clean_client

UNION ALL

SELECT 'Disposition',
    COUNT(*) - COUNT(DISTINCT disp_id)
FROM clean_disp

UNION ALL

SELECT 'Card',
    COUNT(*) - COUNT(DISTINCT card_id)
FROM clean_card

UNION ALL

SELECT 'Loan',
    COUNT(*) - COUNT(DISTINCT loan_id)
FROM clean_loan

UNION ALL

SELECT 'Order',
    COUNT(*) - COUNT(DISTINCT order_id)
FROM clean_order

UNION ALL

SELECT 'Transaction',
    COUNT(*) - COUNT(DISTINCT transaction_id)
FROM clean_trans

UNION ALL

SELECT 'District',
    COUNT(*) - COUNT(DISTINCT district_id)
FROM clean_district;  

-- Unknown Category Validation

SELECT
    'Statement Frequency' AS column_name,
    COUNT(*) AS unknown_count
FROM clean_account
WHERE statement_frequency = 'Unknown'

UNION ALL

SELECT 'Gender', COUNT(*)
FROM clean_client
WHERE gender = 'Unknown'

UNION ALL

SELECT 'Relationship Type', COUNT(*)
FROM clean_disp
WHERE relationship_type = 'Unknown'

UNION ALL

SELECT 'Card Type', COUNT(*)
FROM clean_card
WHERE card_type = 'Unknown'

UNION ALL

SELECT 'Loan Status', COUNT(*)
FROM clean_loan
WHERE loan_status = 'Unknown'

UNION ALL

SELECT 'Payment Category', COUNT(*)
FROM clean_order
WHERE payment_category = 'Unknown'

UNION ALL

SELECT 'Transaction Type', COUNT(*)
FROM clean_trans
WHERE transaction_type = 'Unknown'

UNION ALL

SELECT 'Operation Type', COUNT(*)
FROM clean_trans
WHERE operation_type = 'Unknown'

UNION ALL

SELECT 'Transaction Category', COUNT(*)
FROM clean_trans
WHERE transaction_category = 'Unknown';

-- Missing Value Validation

SELECT
    'Counterparty Bank' AS column_name,
    COUNT(*) - COUNT(counterparty_bank) AS null_count
FROM clean_trans

UNION ALL

SELECT 'Counterparty Account',
    COUNT(*) - COUNT(counterparty_account)
FROM clean_trans

UNION ALL

SELECT 'Unemployment Rate 1995',
    COUNT(*) - COUNT(unemployment_rate_1995)
FROM clean_district

UNION ALL

SELECT 'Crimes 1995',
    COUNT(*) - COUNT(crimes_1995)
FROM clean_district;

-- Verify Original Missing Values

SELECT
    'Counterparty Bank' AS column_name,
    COUNT(*) AS original_missing
FROM raw_trans
WHERE bank IS NULL
    OR TRIM(REPLACE(bank, CHAR(13), '')) = ''

UNION ALL

SELECT 'Counterparty Account', COUNT(*)
FROM raw_trans
WHERE account IS NULL
    OR TRIM(REPLACE(account, CHAR(13), '')) = ''

UNION ALL

SELECT 'Unemployment Rate 1995', COUNT(*)
FROM raw_district
WHERE A12 IS NULL OR TRIM(A12) = '?'

UNION ALL

SELECT 'Crimes 1995', COUNT(*)
FROM raw_district
WHERE A15 IS NULL OR TRIM(A15) = '?';

-- Financial Value Validation

SELECT
    'Transaction Amount' AS metric,
    (SELECT SUM(amount) FROM raw_trans) AS raw_total,
    (SELECT SUM(transaction_amount) FROM clean_trans) AS clean_total

UNION ALL

SELECT 'Account Balance',
    (SELECT SUM(balance) FROM raw_trans),
    (SELECT SUM(account_balance) FROM clean_trans)

UNION ALL

SELECT 'Loan Amount',
    (SELECT SUM(amount) FROM raw_loan),
    (SELECT SUM(loan_amount) FROM clean_loan)

UNION ALL

SELECT 'Monthly Loan Payment',
    (SELECT SUM(payments) FROM raw_loan),
    (SELECT SUM(monthly_payment) FROM clean_loan)

UNION ALL

SELECT 'Scheduled Payment Amount',
    (SELECT SUM(amount) FROM raw_order),
    (SELECT SUM(payment_amount) FROM clean_order);

-- Final Relationship Validation

SELECT
    'Account - District' AS relationship,
    COUNT(*) AS orphan_records
FROM clean_account a
LEFT JOIN clean_district d
    ON a.district_id = d.district_id
WHERE d.district_id IS NULL

UNION ALL

SELECT 'Client - District', COUNT(*)
FROM clean_client c
LEFT JOIN clean_district d
    ON c.district_id = d.district_id
WHERE d.district_id IS NULL

UNION ALL

SELECT 'Disposition - Client', COUNT(*)
FROM clean_disp dp
LEFT JOIN clean_client c
    ON dp.client_id = c.client_id
WHERE c.client_id IS NULL

UNION ALL

SELECT 'Disposition - Account', COUNT(*)
FROM clean_disp dp
LEFT JOIN clean_account a
    ON dp.account_id = a.account_id
WHERE a.account_id IS NULL

UNION ALL

SELECT 'Card - Disposition', COUNT(*)
FROM clean_card ca
LEFT JOIN clean_disp dp
    ON ca.disp_id = dp.disp_id
WHERE dp.disp_id IS NULL

UNION ALL

SELECT 'Loan - Account', COUNT(*)
FROM clean_loan l
LEFT JOIN clean_account a
    ON l.account_id = a.account_id
WHERE a.account_id IS NULL

UNION ALL

SELECT 'Order - Account', COUNT(*)
FROM clean_order o
LEFT JOIN clean_account a
    ON o.account_id = a.account_id
WHERE a.account_id IS NULL

UNION ALL

SELECT 'Transaction - Account', COUNT(*)
FROM clean_trans t
LEFT JOIN clean_account a
    ON t.account_id = a.account_id
WHERE a.account_id IS NULL;   

-- ============================================================
-- PHASE 3: BUSINESS ANALYSIS AND INSIGHTS
-- ============================================================

-- 3.1 Overall Banking KPIs

SELECT
    (SELECT COUNT(*) FROM clean_client)
        AS total_customers,

    (SELECT COUNT(*) FROM clean_account)
        AS total_accounts,

    (SELECT COUNT(*) FROM clean_card)
        AS total_cards,

    (SELECT COUNT(*) FROM clean_trans)
        AS total_transactions,

    (SELECT COUNT(*) FROM clean_loan)
        AS total_loans,

    (SELECT SUM(transaction_amount) FROM clean_trans)
        AS total_transaction_volume,

    (SELECT SUM(loan_amount) FROM clean_loan)
        AS total_loan_amount,

    (SELECT ROUND(AVG(loan_amount), 2) FROM clean_loan)
        AS average_loan_amount;

-- 3.2 Customer and Account Analysis

-- Customer Gender Distribution

SELECT
    gender,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM clean_client),
        2
    ) AS customer_percentage
FROM clean_client
GROUP BY gender
ORDER BY total_customers DESC;

-- Customer Distribution by Region

SELECT
    d.region,
    COUNT(c.client_id) AS total_customers,
    ROUND(
        COUNT(c.client_id) * 100.0 /
        (SELECT COUNT(*) FROM clean_client),
        2
    ) AS customer_percentage
FROM clean_client AS c
INNER JOIN clean_district AS d
    ON c.district_id = d.district_id
GROUP BY d.region
ORDER BY total_customers DESC;

-- Customer Age Group Analysis

WITH customer_age AS (
    SELECT
        client_id,
        TIMESTAMPDIFF(
            YEAR,
            birth_date,
            '1998-12-31'
        ) AS age
    FROM clean_client
),
age_groups AS (
    SELECT
        client_id,
        CASE
            WHEN age < 25 THEN 'Under 25'
            WHEN age BETWEEN 25 AND 34 THEN '25-34'
            WHEN age BETWEEN 35 AND 44 THEN '35-44'
            WHEN age BETWEEN 45 AND 54 THEN '45-54'
            WHEN age BETWEEN 55 AND 64 THEN '55-64'
            WHEN age >= 65 THEN '65+'
            ELSE 'Unknown'
        END AS age_group
    FROM customer_age
)
SELECT
    age_group,
    COUNT(*) AS total_customers
FROM age_groups
GROUP BY age_group
ORDER BY total_customers DESC;

-- Annual Account Opening Trend

SELECT
    YEAR(account_open_date) AS opening_year,
    COUNT(*) AS new_accounts
FROM clean_account
GROUP BY YEAR(account_open_date)
ORDER BY opening_year;

-- Year-over-Year Account Opening Growth

WITH yearly_accounts AS (
    SELECT
        YEAR(account_open_date) AS opening_year,
        COUNT(*) AS new_accounts
    FROM clean_account
    GROUP BY YEAR(account_open_date)
),
previous_year AS (
    SELECT
        opening_year,
        new_accounts,
        LAG(new_accounts) OVER (
            ORDER BY opening_year
        ) AS previous_year_accounts
    FROM yearly_accounts
)
SELECT
    opening_year,
    new_accounts,
    previous_year_accounts,
    ROUND(
        (new_accounts - previous_year_accounts)
        * 100.0 / NULLIF(previous_year_accounts, 0),
        2
    ) AS yoy_growth_percentage
FROM previous_year
ORDER BY opening_year;

-- Account-Level Card Adoption Rate

SELECT
    COUNT(DISTINCT a.account_id) AS total_accounts,
    COUNT(DISTINCT CASE
        WHEN ca.card_id IS NOT NULL
        THEN a.account_id
    END) AS accounts_with_cards,
    ROUND(
        COUNT(DISTINCT CASE
            WHEN ca.card_id IS NOT NULL
            THEN a.account_id
        END) * 100.0 /
        COUNT(DISTINCT a.account_id),
        2
    ) AS card_adoption_percentage
FROM clean_account AS a
LEFT JOIN clean_disp AS dp
    ON a.account_id = dp.account_id
LEFT JOIN clean_card AS ca
    ON dp.disp_id = ca.disp_id;

-- 3.3 Transaction and Cash Flow Analysis

SELECT
    transaction_type,
    COUNT(*) AS total_transactions,
    SUM(transaction_amount) AS total_amount,
    ROUND(AVG(transaction_amount), 2)
        AS average_transaction_amount
FROM clean_trans
GROUP BY transaction_type
ORDER BY total_amount DESC; 

-- Monthly Cash Flow Analysis

WITH monthly_cash_flow AS (
    SELECT
        DATE_FORMAT(transaction_date, '%Y-%m')
            AS transaction_month,

        SUM(
            CASE
                WHEN transaction_type = 'Credit'
                THEN transaction_amount
                ELSE 0
            END
        ) AS total_inflow,

        SUM(
            CASE
                WHEN transaction_type IN ('Debit', 'Withdrawal')
                THEN transaction_amount
                ELSE 0
            END
        ) AS total_outflow

    FROM clean_trans
    GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
)
SELECT
    transaction_month,
    total_inflow,
    total_outflow,
    total_inflow - total_outflow AS net_cash_flow
FROM monthly_cash_flow
ORDER BY transaction_month;

-- Top 10 Most Active Accounts

WITH account_activity AS (
    SELECT
        account_id,
        COUNT(*) AS total_transactions,
        SUM(transaction_amount)
            AS total_transaction_volume
    FROM clean_trans
    GROUP BY account_id
),
ranked_accounts AS (
    SELECT
        account_id,
        total_transactions,
        total_transaction_volume,
        DENSE_RANK() OVER (
            ORDER BY total_transactions DESC
        ) AS activity_rank
    FROM account_activity
)
SELECT *
FROM ranked_accounts
WHERE activity_rank <= 10
ORDER BY activity_rank, account_id;

-- Transaction Analysis by Operation

SELECT
    operation_type,
    COUNT(*) AS total_transactions,
    SUM(transaction_amount) AS total_amount,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS transaction_percentage
FROM clean_trans
GROUP BY operation_type
ORDER BY total_transactions DESC;

-- 3.4 Loan Risk Analysis

SELECT
    loan_status,
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_loan_amount,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (), 2
    ) AS loan_percentage
FROM clean_loan
GROUP BY loan_status
ORDER BY total_loans DESC;

-- Problematic Loan Rate

SELECT
    COUNT(*) AS total_loans,
    SUM(
        CASE
            WHEN loan_status IN (
                'Completed - Unpaid',
                'Ongoing - Overdue'
            ) THEN 1
            ELSE 0
        END
    ) AS problematic_loans,
    ROUND(
        SUM(
            CASE
                WHEN loan_status IN (
                    'Completed - Unpaid',
                    'Ongoing - Overdue'
                ) THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*), 2
    ) AS problematic_loan_percentage
FROM clean_loan;

-- Loan Risk by Region

SELECT
    d.region,
    COUNT(*) AS total_loans,
    SUM(l.loan_amount) AS total_loan_amount,
    SUM(
        CASE
            WHEN l.loan_status IN (
                'Completed - Unpaid',
                'Ongoing - Overdue'
            ) THEN 1
            ELSE 0
        END
    ) AS problematic_loans,
    ROUND(
        SUM(
            CASE
                WHEN l.loan_status IN (
                    'Completed - Unpaid',
                    'Ongoing - Overdue'
                ) THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*), 2
    ) AS problematic_loan_percentage
FROM clean_loan AS l
INNER JOIN clean_account AS a
    ON l.account_id = a.account_id
INNER JOIN clean_district AS d
    ON a.district_id = d.district_id
GROUP BY d.region
ORDER BY problematic_loan_percentage DESC;

-- Loan Risk by Repayment Duration

SELECT
    duration_months,
    COUNT(*) AS total_loans,
    ROUND(AVG(loan_amount), 2)
        AS average_loan_amount,
    SUM(
        CASE
            WHEN loan_status IN (
                'Completed - Unpaid',
                'Ongoing - Overdue'
            ) THEN 1
            ELSE 0
        END
    ) AS problematic_loans,
    ROUND(
        SUM(
            CASE
                WHEN loan_status IN (
                    'Completed - Unpaid',
                    'Ongoing - Overdue'
                ) THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*), 2
    ) AS problematic_loan_percentage
FROM clean_loan
GROUP BY duration_months
ORDER BY duration_months;

-- 3.5 Advanced Business Analysis

-- High-Value Account Segmentation

WITH account_volume AS (
    SELECT
        account_id,
        SUM(transaction_amount) 
            AS total_volume
    FROM clean_trans
    GROUP BY account_id
),
account_segments AS (
    SELECT
        account_id,
        total_volume,
        NTILE(4) OVER (
            ORDER BY total_volume DESC
        ) AS segment
    FROM account_volume
)
SELECT
    CASE
        WHEN segment = 1 THEN 'High Value'
        WHEN segment = 2 THEN 'Medium-High Value'
        WHEN segment = 3 THEN 'Medium-Low Value'
        ELSE 'Low Value'
    END AS account_segment,
    COUNT(*) AS total_accounts,
    ROUND(AVG(total_volume), 2)
        AS average_transaction_volume,
    SUM(total_volume)
        AS total_transaction_volume
FROM account_segments
GROUP BY segment
ORDER BY segment;

-- Account Activity and Loan Performance

WITH account_activity AS (
    SELECT
        account_id,
        COUNT(*) AS total_transactions,
        SUM(transaction_amount)
            AS total_volume
    FROM clean_trans
    GROUP BY account_id
),
loan_analysis AS (
    SELECT
        l.loan_id,
        l.loan_amount,
        COALESCE(a.total_transactions, 0)
            AS total_transactions,
        COALESCE(a.total_volume, 0)
            AS total_volume,
        CASE
            WHEN l.loan_status IN (
                'Completed - Unpaid',
                'Ongoing - Overdue'
            ) THEN 'Problematic'
            ELSE 'Non-Problematic'
        END AS risk_category
    FROM clean_loan AS l
    LEFT JOIN account_activity AS a
        ON l.account_id = a.account_id
)
SELECT
    risk_category,
    COUNT(*) AS total_loans,
    ROUND(AVG(loan_amount), 2)
        AS average_loan_amount,
    ROUND(AVG(total_transactions), 2)
        AS average_transactions,
    ROUND(AVG(total_volume), 2)
        AS average_transaction_volume
FROM loan_analysis
GROUP BY risk_category;