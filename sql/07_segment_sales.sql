-- Business question: Which customer segment generates the most sales?
SELECT
    segment,
    COUNT(DISTINCT customer_id) AS num_customers,
    COUNT(DISTINCT order_id) AS num_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(100.0 * SUM(sales) / (SELECT SUM(sales) FROM orders), 1) AS pct_of_total,
    ROUND(SUM(sales) / COUNT(DISTINCT customer_id), 2) AS sales_per_customer
FROM orders
GROUP BY segment
ORDER BY total_sales DESC;
