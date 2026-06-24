with source as (

    select *
    from {{ source('raw','product_category_name_translation') }}

),

renamed as (

    select
        trim(product_category_name) as product_category_name,
        trim(product_category_name_english) as product_category_name_english,
        _loaded_at,
        _source_file

    from source

)

select *
from renamed