{{ config(materialized = 'table') }}

SELECT
    TO_DATE(date) AS order_date,
    SUM(total_amount) AS daily_revenue
FROM {{ ref('stg_retail_sales_v2') }}
GROUP BY date
ORDER BY order_date