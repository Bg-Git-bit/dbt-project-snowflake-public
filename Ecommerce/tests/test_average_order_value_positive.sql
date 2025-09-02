-- tests/test_average_order_value_positive.sql

SELECT *
FROM {{ ref('fct_orders') }}
WHERE total_amount < 60
