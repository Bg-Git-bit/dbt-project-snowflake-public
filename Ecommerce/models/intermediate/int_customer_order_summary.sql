SELECT
  customer_id,
  COUNT(DISTINCT order_id) AS order_count,
  SUM(total_amount) AS total_spent,
  MIN(created_at) AS first_order_date,
  MAX(created_at) AS last_order_date
FROM {{ ref('stg_orders') }}
GROUP BY customer_id
