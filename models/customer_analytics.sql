{{ config(materialized = 'table') }}

SELECT
    c.customer_id,
    c.gender,
    c.age,
    f.total_spent,
    f.total_orders
FROM {{ ref('dim_customer') }} c
JOIN {{ ref('fct_customer_sales') }} f
ON c.customer_id = f.customer_id