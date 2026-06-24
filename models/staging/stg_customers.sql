with source as (

    select *
    from {{ source('raw','customers') }}

),

renamed as (

    select

        trim(customer_id) as customer_id,

        trim(customer_unique_id)
            as customer_unique_id,

        try_to_number(customer_zip_code_prefix)
            as zip_code,

        initcap(trim(customer_city))
            as customer_city,

        upper(trim(customer_state))
            as customer_state,

        _loaded_at,
        _source_file

    from source

)

select *
from renamed