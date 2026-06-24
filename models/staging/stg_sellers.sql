with source as (

    select *
    from {{ source('raw','sellers') }}

),

renamed as (

    select
        trim(seller_id) as seller_id,
        try_cast(seller_zip_code_prefix as int) as zip_code,
        initcap(trim(seller_city)) as seller_city,
        trim(seller_state) as seller_state,
        _loaded_at,
        _source_file

    from source

)

select *
from renamed