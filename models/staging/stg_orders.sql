select
    cast(order_id as int64) as order_id,
    cast(customer_id as int64) as customer_id,
    cast(product_id as int64) as product_id,
    cast(amount as numeric) as amount,
    lower(trim(status)) as order_status,
    cast(created_at as timestamp) as created_at,
    cast(updated_at as timestamp) as updated_at
from {{ source('raw', 'orders') }}
