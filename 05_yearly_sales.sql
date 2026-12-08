SELECT COUNT(DISTINCT product_id) FROM orders;

-- Is the business growing year over year?
WITH yearly AS (
    SELECT
        strftime('%Y', order_date) AS year,
        ROUND(SUM(sales), 2) AS total_sales
    FROM orders
    GROUP BY year
)
SELECT
    year,
    total_sales,
    LAG(total_sales) OVER (ORDER BY year) AS prev_year_sales,
    ROUND(100.0 * (total_sales - LAG(total_sales) OVER (ORDER BY year))
          / LAG(total_sales) OVER (ORDER BY year), 1) AS yoy_growth_pct
FROM yearly
ORDER BY year;

