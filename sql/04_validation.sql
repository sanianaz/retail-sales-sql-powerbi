USE retail_portfolio;
SELECT COUNT(*) AS row_count, COUNT(DISTINCT sale_id) AS unique_ids, SUM(quantity*unit_price) AS revenue, SUM(quantity*(unit_price-unit_cost)) AS profit FROM retail_sales;
SELECT * FROM retail_sales WHERE quantity <= 0 OR unit_price < 0 OR unit_cost < 0;
-- Retail Sales Analysis
-- Data Quality and KPI Validation
-- Date: 11 December 2026

USE retail_portfolio;

-- Check 1: Record count reconciliation
SELECT COUNT(*) AS total_records
FROM retail_sales;

-- Check 2: Duplicate records
SELECT sale_id, COUNT(*) AS duplicate_count
FROM retail_sales
GROUP BY sale_id
HAVING COUNT(*) > 1;

-- Check 3: Missing values
SELECT *
FROM retail_sales
WHERE customer_id IS NULL
   OR quantity IS NULL
   OR unit_price IS NULL;

-- Check 4: Invalid values
SELECT *
FROM retail_sales
WHERE quantity <= 0
   OR unit_price <= 0
   OR unit_cost < 0;

-- Check 5: Business rule validation
SELECT *
FROM retail_sales
WHERE unit_price < unit_cost;

-- Check 6: Business KPI validation
SELECT
    total_revenue,
    total_cost,
    total_revenue - total_cost AS total_profit,
    total_units_sold,
    total_transactions
FROM (
    SELECT
        SUM(quantity * unit_price) AS total_revenue,
        SUM(quantity * unit_cost) AS total_cost,
        SUM(quantity) AS total_units_sold,
        COUNT(*) AS total_transactions
    FROM retail_sales
) AS sales_summary;

-- Verified MySQL KPI results:
-- Total revenue: 2537710.00 SEK
-- Total cost: 1752960.00 SEK
-- Total profit: 784750.00 SEK
-- Total units sold: 1271
-- Total transactions: 500
