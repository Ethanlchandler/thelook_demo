CREATE OR REPLACE TABLE kpi_revenue_by_category AS
SELECT DATE_TRUNC(o.created_at, MONTH) AS month, p.category, ROUND(SUM(o.sale_price), 2) AS revenue
FROM `bigquery-public-data.thelook_ecommerce.orders` o
JOIN `bigquery-public-data.thelook_ecommerce.products` p ON o.product_id = p.id
WHERE o.status = 'Complete'
GROUP BY month, category
ORDER BY month, revenue DESC;