SELECT DISTINCT
    customer_id,
    gender,
    age
FROM {{ ref('stg_retail_sales_v2') }}