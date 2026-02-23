{{ config(materialized = 'table') }}

SELECT
    product_category,
    SUM(total_amount) AS total_revenue,
    COUNT(*) AS total_orders
FROM {{ ref('stg_retail_sales_v2') }}
GROUP BY product_category