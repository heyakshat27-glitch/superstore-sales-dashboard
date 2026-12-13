-- Which are the top 10 products by sales?
SELECT
    product_name,
    category,
    sub_category,
    COUNT(DISTINCT order_id) AS num_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(100.0 * SUM(sales) / (SELECT SUM(sales) FROM orders), 2) AS pct_of_total
FROM orders
GROUP BY product_id, product_name, category, sub_category
ORDER BY total_sales DESC
LIMIT 10;
