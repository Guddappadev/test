 {{ config(
    schema='bronze'
) }}
select
    {{ dbt_utils.generate_surrogate_key(['tier_id','tier_name','min_spend','max_spend']) }} as surrogate_key,
    cast(tier_id as number) as tier_id,
    trim(tier_name) as tier_name,
    cast(min_spend as number) as min_spend,
    cast(max_spend as number) as max_spend
from {{ ref("customer_tiers") }}
