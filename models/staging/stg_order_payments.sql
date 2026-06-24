with source as (

    select *
    from {{ source('raw','order_payments') }}

),

renamed as (

    select
        trim(order_id) as order_id,

        try_cast(payment_sequential as int) as payment_sequential,
        lower(trim(payment_type)) as payment_type,
        try_cast(payment_installments as int) as payment_installments,

        try_to_number(payment_value,10,2) as payment_value,

        _loaded_at,
        _source_file

    from source

)

select *
from renamed