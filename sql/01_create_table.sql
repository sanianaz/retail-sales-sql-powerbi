CREATE DATABASE IF NOT EXISTS retail_portfolio CHARACTER SET utf8mb4;
USE retail_portfolio;
CREATE TABLE IF NOT EXISTS retail_sales (
 sale_id INT PRIMARY KEY,
 sale_date DATE NOT NULL,
 customer_id INT NOT NULL,
 city VARCHAR(50) NOT NULL,
 product VARCHAR(50) NOT NULL,
 category VARCHAR(50) NOT NULL,
 quantity INT NOT NULL,
 unit_price DECIMAL(10,2) NOT NULL,
 unit_cost DECIMAL(10,2) NOT NULL
);
