{{ config(materialized='table') }}

SELECT
  c.customer_id,
  c.first_name,
  c.last_name,
  c.email,
  c.signup_date,
  c.country_code,
  c.status,
  s.order_count,
  s.total_spent,
  s.first_order_date,
  s.last_order_date
FROM {{ ref('stg_customers') }} c
LEFT JOIN {{ ref('int_customer_order_summary') }} s
  ON c.customer_id = s.customer_id
WHERE c.status != 'test'
