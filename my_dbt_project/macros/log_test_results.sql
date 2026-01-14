{% macro log_test_results(run_results) %}
{% for r in run_results.results %}
    {% if r.unique_id.startswith('test.') %}
        {% set ar = r.adapter_response if 'adapter_response' in r else {} %}
        {% set failing_rows = ar.failures if 'failures' in ar else 0 %}
        {% set rows_affected = ar.rows_affected if 'rows_affected' in ar else 0 %}
        {% set test_type = r.unique_id.split('_')[0] %}

        insert into dbt_audit.test_results(
            test_name, test_type, status, execution_time, rows_affected, failing_rows
        )
        values (
            '{{ r.unique_id }}',
            '{{ test_type }}',
            '{{ r.status }}',
            {{ r.execution_time }},
            {{ rows_affected }},
            {{ failing_rows }}
        );
    {% endif %}
{% endfor %}
{% endmacro %}
