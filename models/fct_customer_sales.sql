SELECT 
    customer_id,
    SUM(total_amount) AS total_spent,
    COUNT(*) AS total_orders
FROM {{ ref('stg_retail_sales_v2') }}
GROUP BY customer_id