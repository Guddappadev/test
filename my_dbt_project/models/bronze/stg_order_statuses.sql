 {{ config(
    schema='bronze'
) }}
select 
 {{ dbt_utils.generate_surrogate_key(['status_code','status_description']) }} as surrogate_key,
    upper(trim(status_code)) as status_code,
    initcap(trim(status_description)) as status_description
from {{ ref("order_statuses") }}
