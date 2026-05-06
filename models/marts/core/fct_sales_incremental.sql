{{
    config(
        materialized='incremental',
        unique_key='order_id',
        incremental_strategy='merge'
    )
}}

select
    o.order_id,
    o.customer_id,
    o.product_id,
    o.amount,
    o.order_status,
    o.created_at,
    o.updated_at,
    date(o.created_at) as order_date
from {{ ref('stg_orders') }} o
where o.order_status = 'completed'

{% if is_incremental() %}
  and o.updated_at > (
      select coalesce(max(updated_at), timestamp('1900-01-01'))
      from {{ this }}
  )
{% endif %}
