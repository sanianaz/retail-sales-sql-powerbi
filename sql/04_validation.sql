USE retail_portfolio;
SELECT COUNT(*) AS row_count, COUNT(DISTINCT sale_id) AS unique_ids, SUM(quantity*unit_price) AS revenue, SUM(quantity*(unit_price-unit_cost)) AS profit FROM retail_sales;
SELECT * FROM retail_sales WHERE quantity <= 0 OR unit_price < 0 OR unit_cost < 0;
