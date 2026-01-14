 {{ config(
    schema='bronze'
) }}
select
    {{ dbt_utils.generate_surrogate_key(['country_code','country_name']) }} as surrogate_key,
    upper(trim(country_code)) as country_code,
    initcap(trim(country_name)) as country_name,
    upper(trim(region)) as region
from {{ ref("countries") }}
