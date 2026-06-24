with source as (

    select *
    from {{ source('raw','order_items') }}

),

renamed as (

    select
        trim(order_id) as order_id,
        try_cast(order_item_id as int) as order_item_id,
        trim(product_id) as product_id,
        trim(seller_id) as seller_id,

        try_to_timestamp(shipping_limit_date) as shipping_limit_date,

        try_to_number(price,10,2) as price,
        try_to_number(freight_value,10,2) as freight_value,

        _loaded_at,
        _source_file

    from source

)

select *
from renamed