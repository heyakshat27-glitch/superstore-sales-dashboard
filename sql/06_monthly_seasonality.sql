-- Business question: Which months have the highest sales?
SELECT
    strftime('%m', order_date) AS month_num,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(100.0 * SUM(sales) / (SELECT SUM(sales) FROM orders), 1) AS pct_of_total
FROM orders
GROUP BY month_num
ORDER BY month_num;
