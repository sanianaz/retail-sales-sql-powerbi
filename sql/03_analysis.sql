USE retail_portfolio;

-- 1. What are total revenue, profit and transaction count?
SELECT SUM(quantity * unit_price) AS revenue, SUM(quantity * (unit_price-unit_cost)) AS profit, COUNT(*) AS transactions FROM retail_sales;

-- 2. How much revenue does each category generate?
SELECT category, SUM(quantity*unit_price) AS revenue FROM retail_sales GROUP BY category ORDER BY revenue DESC;

-- 3. What are the top five products by revenue?
SELECT product, SUM(quantity*unit_price) AS revenue FROM retail_sales GROUP BY product ORDER BY revenue DESC, product LIMIT 5;

-- 4. How does revenue change month by month?
SELECT DATE_FORMAT(sale_date, '%Y-%m') AS sales_month, SUM(quantity*unit_price) AS revenue FROM retail_sales GROUP BY sales_month ORDER BY sales_month;

-- 5. Which city generates the most revenue?
SELECT city, SUM(quantity*unit_price) AS revenue FROM retail_sales GROUP BY city ORDER BY revenue DESC;

-- 6. Which customers have more than five transactions,
-- and how much revenue do they generate?

SELECT
    customer_id,
    SUM(quantity * unit_price) AS total_revenue,
    COUNT(*) AS total_transactions
FROM retail_sales
GROUP BY customer_id
HAVING COUNT(*) > 5
ORDER BY total_transactions DESC, customer_id ASC;
-- 7. What is the average transaction value?
SELECT AVG(quantity*unit_price) AS average_transaction_value FROM retail_sales;

-- 8. Which categories have above-average category revenue?
WITH category_sales AS (SELECT category, SUM(quantity*unit_price) AS revenue FROM retail_sales GROUP BY category) SELECT category, revenue FROM category_sales WHERE revenue > (SELECT AVG(revenue) FROM category_sales) ORDER BY revenue DESC;
