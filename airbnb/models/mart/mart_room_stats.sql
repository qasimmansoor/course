{{
    config(
        materialized = 'table'
    )
}}
WITH dim_listings_w_hosts AS (
    SELECT * FROM {{ref("dim_listings_w_hosts")}}
)
SELECT
    ROOM_TYPE,
    COUNT(*) AS TotalRooms,
    ROUND(AVG(Price), 2) AS AvgPrice,
    ROUND(AVG(minimum_nights), 2) AS AvgMinNights,
    ROUND(AVG(CASE WHEN host_is_superhost = 't' THEN 1 ELSE 0 END) * 100, 2) AS SuperHostPct,
    ROUND(AVG(CASE WHEN host_is_superhost = 'f' THEN 1 ELSE 0 END) * 100, 2) AS NormalHostPct
FROM dim_listings_w_hosts
GROUP BY 1
ORDER BY 2 DESC