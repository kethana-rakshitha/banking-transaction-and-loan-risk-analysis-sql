# Banking Transaction and Loan Risk Analysis Using SQL

## Project Overview

This project presents an end-to-end banking data analysis using MySQL and the Berka Czech Financial Dataset.

The analysis covers customer demographics, account activity, transaction patterns, cash flow, loan repayment performance, and account segmentation across more than one million banking transactions.

## Business Objectives

- Understand customer demographics and geographical distribution.
- Analyze account growth and card adoption.
- Identify transaction patterns and monthly cash flow trends.
- Evaluate loan repayment performance across regions and repayment durations.
- Segment accounts based on transaction volume.
- Explore the relationship between account activity and loan performance.

## Dataset

**Source:** [1999 Czech Financial Dataset – Kaggle](https://www.kaggle.com/datasets/mariammariamr/1999-czech-financial-dataset)

**Original Dataset:** Berka Czech Financial Dataset (Real Anonymized Banking Data)

**Transaction period:** 1993–1998

The dataset consists of eight interconnected tables.

| Table | Description | Records |
|---|---|---:|
| Account | Bank account information | 4,500 |
| Client | Customer demographics | 5,369 |
| Disposition | Customer-account relationships | 5,369 |
| Card | Bank card information | 892 |
| District | Regional demographic information | 77 |
| Loan | Loan and repayment information | 682 |
| Order | Scheduled payment instructions | 6,471 |
| Transaction | Banking transaction records | 1,056,320 |
| **Total** | | **1,079,680** |

## Tools and Technologies

- MySQL 8.4
- MySQL Workbench
- MySQL Command Line Client
- CSV datasets
- GitHub

## SQL Skills Demonstrated

- Database and table creation
- Bulk data import using LOAD DATA LOCAL INFILE
- Data exploration and profiling
- Data cleaning and transformation
- String and date functions
- Aggregate functions
- Conditional aggregation
- CASE expressions
- INNER JOIN and LEFT JOIN
- Subqueries
- Common Table Expressions (CTEs)
- UNION ALL
- Window functions: LAG, DENSE_RANK and NTILE
- Data quality and relationship validation

## Database Relationships
![Banking Database Relationship Diagram](database_relationships.gif)

*Source: Original Berka Czech Financial Dataset relationship diagram.*

The database connects customer, account, transaction, loan, card and district information through shared identifiers.

- District to Account
- District to Client
- Client to Disposition
- Account to Disposition
- Disposition to Card
- Account to Loan
- Account to Order
- Account to Transaction

## Project Workflow

### Phase 1: Database Creation and Data Import

- Created a dedicated banking database.
- Defined eight raw tables with appropriate data types and primary keys.
- Imported CSV datasets into MySQL.
- Verified imported record counts.

### Phase 2: Data Exploration, Cleaning and Validation

- Examined table structures and relationships.
- Identified missing values and blank fields.
- Investigated potential duplicate records.
- Validated numerical, categorical and date values.
- Checked referential integrity.
- Removed hidden carriage return characters where required.
- Translated Czech categorical values into English.
- Converted date strings into date values.
- Created eight cleaned analytical tables while preserving the raw data.
- Validated record counts, financial totals and relationships after cleaning.

### Phase 3: Business Analysis and Insights

#### 3.1 Overall Banking KPIs

- Total customers
- Total accounts
- Total cards
- Total transactions
- Total loans
- Total transaction volume
- Total loan amount
- Average loan amount

#### 3.2 Customer and Account Analysis

- Customer gender distribution
- Customer distribution by region
- Customer age group analysis
- Annual account opening trends
- Year-over-year account growth
- Account-level card adoption

#### 3.3 Transaction and Cash Flow Analysis

- Transaction distribution by type
- Monthly inflow, outflow and net cash flow
- Ranking of the most active accounts
- Transaction distribution by operation

#### 3.4 Loan Risk Analysis

- Loan status distribution
- Problematic loan percentage
- Loan risk by geographical region
- Loan risk by repayment duration

#### 3.5 Advanced Business Analysis

- Account segmentation using transaction volume quartiles
- Comparison of account activity and loan repayment performance

## Key Findings

| Metric | Result |
|---|---:|
| Total customers | 5,369 |
| Total accounts | 4,500 |
| Total transactions | 1,056,320 |
| Total transaction volume | CZK 6.26 billion |
| Total loans | 682 |
| Total loan amount | CZK 103.26 million |
| Account-level card adoption | 19.82% |
| Problematic loans | 76 |
| Problematic loan percentage | 11.14% |

### Business Insights

- The customer base was nearly balanced by gender, with 50.74% male and 49.26% female customers.
- South Moravia had the largest customer population in the dataset.
- Annual account openings peaked in 1996, with 1,363 new accounts.
- Cash withdrawals represented approximately 41.17% of transaction records when classified by operation.
- The top 25% of accounts by transaction volume contributed approximately 59.48% of total transaction volume.
- West Bohemia recorded the highest problematic loan percentage at 15.79%, while North Bohemia recorded the lowest at 1.64%.
- Problematic loans had a higher average loan amount than non-problematic loans in the historical dataset.

## Data Quality Decisions

## SQL Analysis Results

### 1. Overall Banking KPIs

![Banking KPIs](results/01_banking_kpis.png)

### 2. Year-over-Year Account Opening Growth

![Account Growth](results/02_account_growth.png)

### 3. Monthly Cash Flow Analysis

![Monthly Cash Flow](results/03_monthly_cash_flow.png)

### 4. Loan Status Distribution

![Loan Status Distribution](results/04_loan_status.png)

### 5. Regional Loan Risk Analysis

![Regional Loan Risk](results/05_regional_loan_risk.png)

### 6. High-Value Account Segmentation

![Account Segmentation](results/06_account_segmentation.png)

---

- Retained two potential duplicate zero-value interest transactions because duplication could not be confirmed.
- Preserved legitimate negative account balances and zero-value transactions.
- Converted unavailable district unemployment and crime statistics into NULL values.
- Preserved the original raw tables for traceability.
  

## Repository Structure

```text
banking-transaction-and-loan-risk-analysis-sql/
├── Banking_analysis.sql
├── database_relationships.gif
├── README.md
└── results/
    ├── 01_banking_kpis.png
    ├── 02_account_growth.png
    ├── 03_monthly_cash_flow.png
    ├── 04_loan_status.png
    ├── 05_regional_loan_risk.png
    └── 06_account_segmentation.png
```

## How to Run the Project

1. Install MySQL Server and MySQL Workbench.
2. Download and extract the Berka Czech Financial Dataset.
3. Download Banking_analysis.sql from this repository.
4. Open the SQL script in MySQL Workbench.
5. Replace /path/to/dataset/ with the actual CSV directory path.
6. Enable LOCAL INFILE on both the MySQL server and client.
7. Verify the CSV delimiters and line endings.
8. Execute the script phase by phase in a fresh project database.
9. Verify the imported record counts before proceeding with data cleaning and business analysis.

## Project Limitations

- The dataset contains historical banking information and does not represent current banking conditions.
- Problematic loans include completed unpaid loans and ongoing overdue loans; this metric is not a confirmed default rate.
- Transaction volume represents recorded account activity, not bank revenue or profitability.
- Account activity and loan performance comparisons are descriptive and do not establish causation or predict future loan defaults.

## Conclusion

This project demonstrates an end-to-end SQL data analytics workflow, from database creation and raw data preparation to advanced business analysis.

It highlights the practical application of SQL in transforming large banking datasets into structured, meaningful business insights.

## Author

**Kethana Rakshitha**

Aspiring Data Analyst | SQL | Data Cleaning | Business Analytics
