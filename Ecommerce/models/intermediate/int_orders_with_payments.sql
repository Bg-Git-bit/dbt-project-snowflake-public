SELECT
  o.order_id,
  o.customer_id,
  o.total_amount,
  o.created_at AS order_created_at,
  p.payment_id,
  p.amount_paid,
  p.payment_method,
  p.status AS payment_status,
  p.created_at AS payment_created_at
FROM {{ ref('stg_orders') }} o
LEFT JOIN {{ ref('stg_payments') }} p
  ON o.order_id = p.order_id