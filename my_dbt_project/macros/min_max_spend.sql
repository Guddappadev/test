{% test min_max_spend(model) %}
SELECT *
FROM {{ model }}
WHERE min_spend > max_spend
{% endtest %}