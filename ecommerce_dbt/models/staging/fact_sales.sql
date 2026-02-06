{{ config(materialized='table') }}

select
    o.order_id,
    o.order_purchase_date,
    o.customer_id,
    o.order_status,
    coalesce(p.total_payment, 0) as total_payment
from {{ ref('stg_orders') }} o
left join {{ ref('stg_order_payments') }} p
    on o.order_id = p.order_id
where o.order_status = 'delivered'
