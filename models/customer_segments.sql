{{ config(materialized = 'table') }}

SELECT
    customer_id,
    total_spent,
    total_orders,
    CASE 
        WHEN total_spent > 1000 THEN 'High Value'
        WHEN total_spent > 500 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment,
    CASE 
        WHEN total_orders > 1 THEN 'Repeat'
        ELSE 'One-time'
    END AS customer_type
FROM {{ ref('fct_customer_sales') }}