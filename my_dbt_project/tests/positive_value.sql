-- tests/test_min_spend_positive.sql

SELECT *
FROM {{ ref('stg_customer_tiers') }}
WHERE min_spend < 0