SELECT
  DATE_TRUNC('month', order_created_at) AS revenue_month,
  SUM(total_amount) AS monthly_revenue
FROM {{ ref('fct_orders') }}
GROUP BY 1
ORDER BY 1
