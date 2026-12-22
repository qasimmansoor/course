{{
    config(
        materialized = "table"
    )
}}
WITH src_hosts AS(
    SELECT * from {{ref("src_hosts")}}
)
SELECT
    host_id,
    CASE 
        WHEN host_name is null then 'Anonymous' else host_name end
    AS host_name,
    is_superhost,
    created_at,
    updated_at
FROM src_hosts