with source as (

    select *
    from {{ source('raw','order_reviews') }}

),

renamed as (

    select
        trim(review_id) as review_id,
        trim(order_id) as order_id,

        try_cast(review_score as int) as review_score,

        nullif(trim(review_comment_title),'') as review_comment_title,
        nullif(trim(review_comment_message),'') as review_comment_message,

        try_to_timestamp(review_creation_date) as review_creation_date,
        try_to_timestamp(review_answer_timestamp) as review_answer_timestamp,

        _loaded_at,
        _source_file

    from source

)

select *
from renamed