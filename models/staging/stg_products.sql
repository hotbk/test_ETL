select
    cast(product_id as int64) as product_id,
    trim(product_name) as product_name,
    trim(category) as category
from {{ source('raw', 'products') }}
