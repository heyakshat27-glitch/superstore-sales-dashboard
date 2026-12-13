-- Which categories and sub-categories sell the most?
SELECT
    category,
    sub_category,
    COUNT(DISTINCT order_id) AS num_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(100.0 * SUM(sales) / (SELECT SUM(sales) FROM orders), 1) AS pct_of_total
FROM orders
GROUP BY category, sub_category
ORDER BY total_sales DESC;
