with source as (
    select * from {{ source('raw', 'olist_order_payments') }}
),

agg as (
    select
        order_id,
        sum(payment_value)::numeric(18,2) as total_payment
    from source
    group by order_id
)

select * from agg
