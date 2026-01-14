{% test validate_country_code_length(model, column_name) %}
SELECT *
FROM {{ model }}
WHERE LENGTH({{ column_name }}) != 2
{% endtest %}