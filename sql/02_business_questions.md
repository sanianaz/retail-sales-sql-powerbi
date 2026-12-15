
# Retail Sales — Business Analysis Questions

## Business Objective

Analyse retail sales data to understand revenue, profitability,
customer purchasing behaviour, product performance and regional
sales trends using MySQL.

## Business Questions

1. What are the total revenue, gross profit and sales record count?
2. How much revenue does each category generate?
3. What are the top five products by revenue?
4. How does revenue change month by month?
5. Which city generates the most revenue?
6. Which customers have more than five sales records, and how much revenue do they generate?
7. What is the average revenue per sale record?
8. Which categories have above-average category revenue?

## Data Granularity

Each row represents a uniquely identified sale record,
identified by sale_id.

## SQL Techniques

- Aggregate functions: SUM, COUNT and AVG
- GROUP BY and HAVING
- ORDER BY and LIMIT
- Date formatting and monthly aggregation
- Common Table Expressions (CTEs)
- Subqueries

## Implementation

The SQL queries are available in `03_analysis.sql`.
Data validation checks are maintained in `04_validation.sql`.
