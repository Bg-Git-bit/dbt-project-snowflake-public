{{config(materialized='table')}}

SELECT
  payment_id,
  order_id,
  amount_paid,
  payment_method,
  status as payment_status,
  created_at as payment_created_at
FROM {{ ref('stg_payments') }}
WHERE payment_status = 'success'
