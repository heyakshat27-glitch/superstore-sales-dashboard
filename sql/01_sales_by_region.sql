
-- Which region generates the most sales?
SELECT
    region,
    COUNT(DISTINCT order_id) AS num_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(100.0 * SUM(sales) / (SELECT SUM(sales) FROM orders), 1) AS pct_of_total
FROM orders
GROUP BY region
ORDER BY total_sales DESC;
