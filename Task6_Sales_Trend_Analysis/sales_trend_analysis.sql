-- Create Database
CREATE DATABASE sales_analysis;
USE sales_analysis;


-- Create Table
CREATE TABLE online_sales (
    order_id INT,
    order_date DATE,
    amount DECIMAL(10,2),
    product_id INT
);


-- Insert Sample Data
INSERT INTO online_sales VALUES
(1,'2024-01-05',500,101),
(2,'2024-01-10',700,102),
(3,'2024-02-08',900,103),
(4,'2024-02-15',1200,104),
(5,'2024-03-01',800,101),
(6,'2024-03-20',1500,105),
(7,'2024-04-12',1000,102),
(8,'2024-04-25',1100,103),
(9,'2024-05-05',2000,104),
(10,'2024-05-18',2500,105);


-- Display Data
SELECT * FROM online_sales;


-- Monthly Revenue Analysis
SELECT
    YEAR(order_date) AS Year,
    MONTH(order_date) AS Month,
    SUM(amount) AS Revenue
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY Year, Month;


-- Monthly Order Volume Analysis
SELECT
    YEAR(order_date) AS Year,
    MONTH(order_date) AS Month,
    COUNT(DISTINCT order_id) AS Order_Volume
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY Year, Month;


-- Revenue and Volume Together
SELECT
    YEAR(order_date) AS Year,
    MONTH(order_date) AS Month,
    SUM(amount) AS Revenue,
    COUNT(DISTINCT order_id) AS Order_Volume
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY Year, Month;



-- Top 3 Months by Sales
SELECT
    YEAR(order_date) AS Year,
    MONTH(order_date) AS Month,
    SUM(amount) AS Revenue
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY Revenue DESC
LIMIT 3;