select
    o.order_id,
    o.customer_id,
    o.product_id,
    o.amount,
    o.order_status,
    o.created_at,
    date(o.created_at) as order_date
from {{ ref('stg_orders') }} o
where o.order_status = 'completed'
-- test pull request CI
