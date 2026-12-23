{% test value_in_range(model, column_name, value_min, value_max) %}
{{ config (severity = 'warn')}}
SELECT
    *
FROM
    {{ model }}
WHERE
    {{ column_name }} NOT BETWEEN
    {{ value_min }} AND {{ value_max }}
{% endtest %}