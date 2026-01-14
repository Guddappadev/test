{% macro log_model_results(manifest, run_results) %}

{% for r in run_results.results %}
    {% if r.unique_id.startswith('model.') or r.unique_id.startswith('seed.') %}

        {% set ar = r.adapter_response if 'adapter_response' in r else {} %}
        {% set rows_inserted = ar.rows_inserted if 'rows_inserted' in ar else 0 %}
        {% set rows_updated = ar.rows_updated if 'rows_updated' in ar else 0 %}
        {% set rows_deleted = ar.rows_deleted if 'rows_deleted' in ar else 0 %}

        {% if r.materialization != 'ephemeral' and r.unique_id in manifest.nodes %}
            {% set compiled_sql = manifest.nodes[r.unique_id].compiled_sql %}
            {% set sql_hash = compiled_sql | hash_md5 %}
        {% else %}
            {% set sql_hash = None %}
        {% endif %}

        insert into dbt_audit.model_runs(
            model_name, status, execution_time, materialization,
            rows_inserted, rows_updated, rows_deleted, sql_hash
        )
        values (
            '{{ r.unique_id }}',
            '{{ r.status }}',
            {{ r.execution_time }},
            '{{ r.materialization }}',
            {{ rows_inserted }},
            {{ rows_updated }},
            {{ rows_deleted }},
            {% if sql_hash %}'{{ sql_hash }}'{% else %}NULL{% endif %}
        );

    {% endif %}
{% endfor %}

{% endmacro %}
