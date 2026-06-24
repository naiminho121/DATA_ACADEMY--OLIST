with source as (

    select *
    from {{ source('raw','products') }}

),

renamed as (

    select
        trim(product_id) as product_id,
        trim(product_category_name) as product_category_name,
        try_cast(product_name_lenght as int) as product_name_length,
        try_cast(product_description_lenght as int) as product_description_length,
        try_cast(product_photos_qty as int) as product_photos_qty,

        try_cast(product_weight_g as int) as product_weigth_g,
        try_cast(product_length_cm as int) as product_length_cm,
        try_cast(product_height_cm as int) as product_heigth_cm,
        try_cast(product_width_cm as int) as product_width_cm,

        _loaded_at,
        _source_file

    from source

)

select *
from renamed