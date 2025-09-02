{{
  config(
    materialized='incremental',
    unique_key='order_id',
    incremental_strategy='merge'
  )
}}

SELECT
  o.order_id,
  o.customer_id,
  o.total_amount,
  o.order_created_at,
  o.payment_id,
  o.amount_paid,
  o.payment_method,
  o.payment_status
FROM {{ ref('int_orders_with_payments') }} o

{% if is_incremental() %}
 where o.order_created_at>=(select Max(order_created_at) from {{this}})
{% endif %}