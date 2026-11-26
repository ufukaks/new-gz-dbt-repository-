with 

source as (

    select * from {{ source('raw', 'ship') }}

),

renamed as (

    select
        cast(ship_cost as float64) as ship_cost
    from {{ source('raw', 'ship') }}

)

select * from renamed