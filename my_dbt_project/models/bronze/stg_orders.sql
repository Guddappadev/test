
 {{ config(
    materialized = 'incremental',schema='bronze'   , incremental_strategy='merge',
    unique_key='order_id'
) }}

select
    {{ dbt_utils.generate_surrogate_key(['order_id','customer_id','order_Date','status_code']) }} as surrogate_key,
    order_id,
    customer_id,
    order_date,
    upper(trim(status_code)) as order_status,
    cast(order_amount as number) as order_amount,
  TIER_ID, COUNTRY_CODE
from {{ ref("orders") }}

{% if is_incremental() %}
  where order_date > (select max(order_date) from {{ this }})
{% endif %}
