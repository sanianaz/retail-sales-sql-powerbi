-- Retail Sales Analysis
-- Advanced SQL Analysis using CTEs
-- Date: 15 December 2026

USE retail_portfolio;


-- Q1: Calculate total revenue per customer

WITH customer_revenue AS (
    SELECT
        customer_id,
        SUM(quantity * unit_price) AS total_revenue
    FROM retail_sales
    GROUP BY customer_id
)
SELECT *
FROM customer_revenue
ORDER BY total_revenue DESC, customer_id ASC;


-- Q2: Calculate average revenue per customer

WITH customer_revenue AS (
    SELECT
        customer_id,
        SUM(quantity * unit_price) AS total_revenue
    FROM retail_sales
    GROUP BY customer_id
)
SELECT
    ROUND(AVG(total_revenue), 2) AS avg_customer_revenue
FROM customer_revenue;


-- Q3: Identify customers generating
-- above-average customer revenue

WITH customer_revenue AS (
    SELECT
        customer_id,
        SUM(quantity * unit_price) AS total_revenue
    FROM retail_sales
    GROUP BY customer_id
)
SELECT
    customer_id,
    total_revenue
FROM customer_revenue
WHERE total_revenue > (
    SELECT AVG(total_revenue)
    FROM customer_revenue
)
ORDER BY total_revenue DESC, customer_id ASC;
