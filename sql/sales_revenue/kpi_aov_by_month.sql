CREATE OR REPLACE TABLE kpi_aov_by_month AS
SELECT DATE_TRUNC(created_at, MONTH) AS month,
ROUND(SUM(sale_price) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status = 'Complete'
GROUP BY month
ORDER BY month;