with source as 
(
select * from  {{source('raw','payments_raw')}} WHERE status != 'failed'
)

SELECT
  payment_id ,
  order_id,
  amount_paid ,
  status,
  payment_method,
  TO_TIMESTAMP(created_at) AS created_at
FROM source
