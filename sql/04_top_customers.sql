-- Business question: Who are the top 10 customers by total spend?
SELECT
    customer_id,
    customer_name,
    segment,
    COUNT(DISTINCT order_id) AS num_orders,
    ROUND(SUM(sales), 2) AS total_spent,
    ROUND(100.0 * SUM(sales) / (SELECT SUM(sales) FROM orders), 2) AS pct_of_total
FROM orders
GROUP BY customer_id, customer_name, segment
ORDER BY total_spent DESC
LIMIT 10; 


