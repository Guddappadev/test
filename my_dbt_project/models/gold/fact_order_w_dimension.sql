{{ config(
    materialized = 'view',schema='gold'
) }}

select
    /* ======================
       FACT COLUMNS
       ====================== */
    f.order_id,
    f.order_date,
    f.order_amount,
    f.customer_id,

    /* ======================
       ORDER STATUS
       ====================== */
    f.order_status,
    os.status_description,

    /* ======================
       CUSTOMER TIER
       ====================== */
    f.tier_id,
    ct.tier_name,
    ct.min_spend,
    ct.max_spend,

    /* ======================
       COUNTRY / REGION
       ====================== */
    f.country_code,
    co.country_name,
    co.region,

    /* ======================
       CALENDAR ATTRIBUTES
       ====================== */
    cal.year,
    cal.month,
    cal.day,
    cal.is_weekend

from {{ ref('fact_orders') }} f

/* ======================
   JOIN DIMENSIONS (SCD)
   ====================== */

left join {{ ref('dim_order_statuses') }} os
    on f.order_status = os.status_code
   and os.dbt_valid_to is null

left join {{ ref('dim_customer_tiers') }} ct
    on f.tier_id = ct.tier_id
   and ct.dbt_valid_to is null

left join {{ ref('dim_countries') }} co
    on f.country_code = co.country_code
   and co.dbt_valid_to is null

left join {{ ref('dim_calendar') }} cal
    on f.order_date = cal.calendar_date
   and cal.dbt_valid_to is null

/* ======================
   FACT SCD FILTER
   ====================== */
where f.dbt_valid_to is null
