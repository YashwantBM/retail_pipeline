{{ config(materialized = 'table') }}

SELECT * 
FROM RETAIL_DB.RETAIL_SCHEMA.RETAIL_SALES 