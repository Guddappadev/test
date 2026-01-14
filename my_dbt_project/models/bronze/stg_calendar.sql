 {{ config(
    schema='bronze'
) }}
select
    date as calendar_date ,
    {{ dbt_utils.generate_surrogate_key(['date','year','month','day']) }} as calendar_id,
    cast(year as int) as year,
    cast(month as int) as month,
    cast(day as int) as day,
    lower (is_weekend)  as is_weekend
from {{ ref('calendar') }}
