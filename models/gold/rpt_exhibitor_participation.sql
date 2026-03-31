{{ config(materialized='table', tags=['gold', 'report']) }}

-- GOLD LAYER - REPORT: EXHIBITOR PARTICIPATION
-- Summary of exhibitor participation by show

SELECT
    s.show_id,
    s.name AS show_name,
    s.show_date,
    COUNT(DISTINCT es.exhibitor_id) AS num_exhibitors,
    COUNT(DISTINCT esc.cavy_id) AS num_cavies
FROM {{ ref('dim_show') }} s
LEFT JOIN {{ ref('fct_exhibitor_show') }} es ON s.show_id = es.show_id
LEFT JOIN {{ ref('fct_exhibitor_show_cavy') }} esc ON es.exhibitor_show_id = esc.exhibitor_show_id
GROUP BY s.show_id, s.name, s.show_date
