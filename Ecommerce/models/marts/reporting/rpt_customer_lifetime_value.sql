SELECT
  customer_id,
  total_spent,
  order_count,
  total_spent / NULLIF(order_count, 0) AS avg_order_value,
  DATEDIFF('day', first_order_date, CURRENT_DATE) AS customer_tenure_days,
  (total_spent / NULLIF(order_count, 0)) * (DATEDIFF('day', first_order_date, CURRENT_DATE) / 30) AS clv_estimate
FROM {{ ref('dim_customers') }}
WHERE order_count > 0
