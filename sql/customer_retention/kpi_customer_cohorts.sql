CREATE OR REPLACE TABLE kpi_customer_cohorts AS
WITH first_purchase AS (
  SELECT user_id, MIN(DATE_TRUNC(created_at, MONTH)) AS cohort_month
  FROM `bigquery-public-data.thelook_ecommerce.orders`
  WHERE status = 'Complete'
  GROUP BY user_id
),
purchases AS (
  SELECT user_id, DATE_TRUNC(created_at, MONTH) AS purchase_month
  FROM `bigquery-public-data.thelook_ecommerce.orders`
  WHERE status = 'Complete'
)
SELECT f.cohort_month, p.purchase_month, COUNT(DISTINCT p.user_id) AS active_users
FROM first_purchase f
JOIN purchases p ON f.user_id = p.user_id
GROUP BY cohort_month, purchase_month
ORDER BY cohort_month, purchase_month;