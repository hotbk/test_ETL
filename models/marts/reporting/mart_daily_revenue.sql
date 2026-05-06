select
    order_date,
    count(distinct order_id) as total_orders,
    sum(amount) as total_revenue
from {{ ref('fct_sales') }}
group by 1
