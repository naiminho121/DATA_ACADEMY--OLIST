with source as (

    select *
    from {{ source('raw','geolocation') }}

),

cleaned as (

    select

        try_to_number(
            nullif(trim(geolocation_zip_code_prefix),'')
        ) as geolocation_zip_code_prefix,

        try_to_double(
            nullif(trim(geolocation_lat),'')
        ) as latitude,

        try_to_double(
            nullif(trim(geolocation_lng),'')
        ) as longitude,

        initcap(trim(geolocation_city))
            as city,

        upper(trim(geolocation_state))
            as state

    from source

),

filtered as (

    select *
    from cleaned
    where latitude between -34 and 5
      and longitude between -74 and -34
      and geolocation_zip_code_prefix is not null

)

select

    geolocation_zip_code_prefix,

    avg(latitude) as latitude,

    avg(longitude) as longitude,

    any_value(city) as city,

    any_value(state) as state

from filtered

group by geolocation_zip_code_prefix