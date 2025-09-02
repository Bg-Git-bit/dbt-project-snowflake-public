SELECT
  customer_id,
  total_spent,
  RANK() OVER (ORDER BY total_spent DESC) AS revenue_rank
FROM {{ ref('dim_customers') }}
WHERE total_spent IS NOT NULL
