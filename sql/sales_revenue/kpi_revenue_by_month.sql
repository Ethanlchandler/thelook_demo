CREATE OR REPLACE TABLE kpi_revenue_by_month AS
SELECT DATE_TRUNC(created_at, MONTH) AS month, ROUND(SUM(sale_price), 2) AS total_revenue
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status = 'Complete'
GROUP BY month
ORDER BY month;