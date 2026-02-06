{{ config(materialized='view') }}

select
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp::date as order_purchase_date
from {{ source('raw', 'olist_orders') }}
