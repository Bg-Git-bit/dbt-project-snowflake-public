SELECT
  o.customer_id,
  COUNT(DISTINCT p.payment_id) AS total_payments,
  SUM(p.amount_paid) AS total_paid
FROM {{ ref('stg_orders') }} o
LEFT JOIN {{ ref('stg_payments') }} p
  ON o.order_id = p.order_id
GROUP BY o.customer_id
