# Retail Sales Analysis | SQL & Power BI

## Overview
This is a personal learning project using a synthetic retail dataset to practise SQL and build a Power BI dashboard. The aim is to understand sales performance, customer activity and profitability.

## Dataset
500 simulated single-product transactions, January–June 2026, four Swedish cities. Prices and costs are in SEK. Each row represents one transaction. No real customer information is used.

## Tools
MySQL 8+, Power BI Desktop, CSV.

## Getting started
1. Run `sql/01_create_table.sql` in MySQL Workbench.
2. Refresh the schema list. Right-click the `retail_sales` table and choose Table Data Import Wizard. Select `data/retail_sales.csv`, choose the existing table and map the matching columns. Import only once.
3. Run `sql/04_validation.sql` and compare the results below.
4. Try the questions in `sql/02_business_questions.md` before checking `sql/03_analysis.sql`.
5. Follow `powerbi/dashboard_guide.md` to create the dashboard.

## Expected validation results
| Metric | Value |
|---|---:|
| Transactions | 500 |
| Unique sale IDs | 500 |
| Total revenue (SEK) | 2,537,710 |
| Total profit (SEK) | 784,750 |
| Average transaction value (SEK) | 5,075.42 |

## Status
Starter dataset and SQL scripts prepared. SQL execution in MySQL and Power BI dashboard creation are still to be completed by the learner. The dataset was generated for practice with AI assistance.
