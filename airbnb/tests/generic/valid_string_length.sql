{% test valid_string_length(model, column_name, min_len, max_len) %}
{{
  config(
    severity = 'warn',
    )
}}
SELECT 
    * 
FROM 
    {{model}}
WHERE
    len({{ column_name }})
    NOT BETWEEN {{min_len}} AND {{max_len}}
{% endtest %}
