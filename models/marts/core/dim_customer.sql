select
    customer_id,
    customer_name,
    province
from {{ ref('stg_customers') }}

------new
