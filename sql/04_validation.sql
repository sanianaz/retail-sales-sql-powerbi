-- Retail Sales Analysis
-- Data Quality and KPI Validation
-- Last updated: 15 December 2026

USE retail_portfolio;

-- Check 1: Record count reconciliation
-- Expected count based on documented dataset baseline

SELECT
    COUNT(*) AS actual_records,
    500 AS expected_records,
    CASE
        WHEN COUNT(*) = 500 THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status
FROM retail_sales;


-- Check 2: Duplicate sale identifiers

SELECT
    sale_id,
    COUNT(*) AS duplicate_count
FROM retail_sales
GROUP BY sale_id
HAVING COUNT(*) > 1;


-- Check 3: Missing and empty values

SELECT *
FROM retail_sales
WHERE sale_id IS NULL
   OR sale_date IS NULL
   OR customer_id IS NULL
   OR city IS NULL
   OR TRIM(city) = ''
   OR product IS NULL
   OR TRIM(product) = ''
   OR category IS NULL
   OR TRIM(category) = ''
   OR quantity IS NULL
   OR unit_price IS NULL
   OR unit_cost IS NULL;


-- Check 4: Invalid numerical values

SELECT *
FROM retail_sales
WHERE quantity <= 0
   OR unit_price <= 0
   OR unit_cost < 0;


-- Check 5: Identify below-cost sales for review
-- Below-cost sales may be valid promotional sales.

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


-- Previously verified MySQL KPI results:
-- Total revenue: 2537710.00 SEK
-- Total cost: 1752960.00 SEK
-- Total profit: 784750.00 SEK
-- Total units sold: 1271
-- Total transactions: 500
