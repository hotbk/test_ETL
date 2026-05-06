select
    cast(customer_id as int64) as customer_id,
    trim(customer_name) as customer_name,
    trim(province) as province
from {{ source('raw', 'customers') }}
