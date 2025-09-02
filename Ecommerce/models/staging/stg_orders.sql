with source as 
(
    select * from {{ source('raw','orders_raw')}} WHERE status NOT LIKE 'test'
)

SELECT
  order_id,
  customer_id,
  total_amount,
  status,
  created_at,
  updated_at
FROM source
