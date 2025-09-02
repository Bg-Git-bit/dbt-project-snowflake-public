with source as 
(
    select * from {{ source('raw','customers_raw')}} WHERE status IS NOT NULL
)

SELECT
  customer_id,
  first_name,
  last_name,
  email,
  status,
  country_code,
  TO_DATE(signup_date) AS signup_date,
  updated_at
FROM source

