use details;

select* from online_sales;

USE online_sales;
 
-- Monthly revenue & order volume

SELECT
    DATE_FORMAT(order_date, '%Y-%m-01') AS month,
    SUM(amount)                          AS revenue,
    COUNT(DISTINCT order_id)             AS order_volume
FROM online_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m-01')
ORDER BY month;

-- Limit results to a specific period

SELECT
    DATE_FORMAT(order_date, '%Y-%m-01') AS month,
    SUM(amount)                          AS revenue,
    COUNT(DISTINCT order_id)             AS order_volume
FROM online_sales
WHERE order_date >= '2024-01-01' 
  AND order_date < '2025-01-01'
GROUP BY DATE_FORMAT(order_date, '%Y-%m-01')
ORDER BY month;

-- Top 3 months by revenue 

SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month_year,
    SUM(amount) AS monthly_revenue
FROM
    online_sales
GROUP BY
    DATE_FORMAT(order_date, '%Y-%m')
ORDER BY
    monthly_revenue DESC
LIMIT 3;




-- Handling NULLs in revenue
SELECT
    DATE_FORMAT(order_date, '%Y-%m-01') AS month,
    SUM(COALESCE(amount,0))              AS revenue,
    COUNT(DISTINCT order_id)             AS order_volume
FROM online_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m-01')
ORDER BY month;





