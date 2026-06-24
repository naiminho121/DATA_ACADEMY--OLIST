with source as (

    select *
    from {{ source('raw','orders') }}

),

renamed as (

    select
        trim(order_id) as order_id,
        trim(customer_id) as customer_id,
        lower(trim(order_status)) as order_status,

        try_to_timestamp(order_purchase_timestamp) as purchase_timestamp,
        try_to_timestamp(order_approved_at) as approved_at,
        try_to_timestamp(order_delivered_carrier_date) as delivered_carrier_at,
        try_to_timestamp(order_delivered_customer_date) as delivered_customer_at,
        try_to_timestamp(order_estimated_delivery_date) as estimated_delivery_date,

        _loaded_at,
        _source_file

    from source

)

select *
from renamed