# Retail Sales Analysis | SQL & Power BI

## Project Overview

A personal data analytics portfolio project using a synthetic retail dataset to analyse sales performance, customer purchasing activity, profitability and data quality.

The project combines SQL-based business analysis, data validation and Power BI dashboard development.

## Business Objectives

- Analyse overall sales performance and profitability.
- Identify top-performing products and categories.
- Analyse monthly revenue trends.
- Compare sales performance across cities.
- Identify high-value and frequent customers.
- Validate data quality and financial KPIs.
- Develop an interactive Power BI dashboard.

## Dataset

- 500 simulated single-product transactions
- Period: January–June 2026
- Four Swedish cities
- Currency: SEK
- Granularity: One transaction per row

The dataset is synthetic and was generated with AI assistance for educational purposes. No real customer information is used.

## Tools and Technologies

- MySQL 8+
- MySQL Workbench
- SQL
- Power BI Desktop
- DAX
- CSV
- GitHub

## SQL Skills Demonstrated

- SELECT, WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate functions
- Date functions
- CASE expressions
- Subqueries
- Common Table Expressions (CTEs)
- Data quality validation
- Financial KPI calculations
- Customer revenue analysis

## Repository Structure

| File | Description |
|---|---|
| data/retail_sales.csv | Synthetic retail dataset |
| sql/01_create_table.sql | Database and table creation |
| sql/02_business_questions.md | Business analysis questions |
| sql/03_analysis.sql | SQL business analysis |
| sql/04_validation.sql | Data quality and KPI validation |
| sql/05_advanced_analysis.sql | CTE-based customer analysis |
| powerbi/dashboard_guide.md | Power BI dashboard implementation guide |

## SQL KPI Results

Previously recorded MySQL results:

| Metric | Value |
|---|---:|
| Total transactions | 500 |
| Total units sold | 1,271 |
| Total revenue (SEK) | 2,537,710 |
| Total cost (SEK) | 1,752,960 |
| Total gross profit (SEK) | 784,750 |
| Average transaction value (SEK) | 5,075.42 |
| Gross profit margin | 30.92% |

## Data Quality Checks

- Record count reconciliation
- Duplicate sale identifiers
- Missing and empty values
- Invalid numerical values
- Below-cost sales requiring review
- Revenue, cost and profit reconciliation

## Advanced Customer Analysis

Common Table Expressions (CTEs) are used to:

- Calculate total revenue per customer.
- Calculate average revenue per customer.
- Identify customers generating above-average revenue.

## Power BI Dashboard

The planned dashboard includes:

- Revenue, profit and transaction KPI cards
- Average transaction value
- Revenue by product category
- Monthly revenue trends
- Revenue by city
- Interactive city and category slicers

Dashboard development is currently in progress.

## Getting Started

1. Run sql/01_create_table.sql in MySQL Workbench.
2. Import data/retail_sales.csv into the retail_sales table using the Table Data Import Wizard.
3. Run sql/04_validation.sql to validate the dataset.
4. Review the business questions in sql/02_business_questions.md.
5. Execute sql/03_analysis.sql.
6. Execute sql/05_advanced_analysis.sql.
7. Follow powerbi/dashboard_guide.md to build the Power BI dashboard.

## Project Status

- [x] Dataset preparation
- [x] Database and table creation
- [x] Initial SQL business analysis
- [x] Initial KPI reconciliation
- [x] Enhanced data quality scripts
- [x] CTE-based analysis scripts
- [x] Power BI implementation guide
- [ ] Execute and verify newly added SQL queries
- [ ] Complete Power BI dashboard
- [ ] Reconcile Power BI and SQL results
- [ ] Upload PBIX file and dashboard screenshots

## Author

Sania Akbar Naz

Data Engineering | Data Analytics | Business Intelligence

This project is part of my ongoing professional development in data analytics and business intelligence.
