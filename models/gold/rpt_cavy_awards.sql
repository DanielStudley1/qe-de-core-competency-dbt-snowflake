{{ config(materialized='table', tags=['gold', 'report']) }}

-- GOLD LAYER - REPORT: CAVY AWARDS
-- List of cavies and their awards by show

SELECT
    s.show_id,
    s.name AS show_name,
    c.cavy_id,
    c.tag AS cavy_tag,
    sr.division,
    sr.award
FROM {{ ref('fct_showmanship_result') }} sr
LEFT JOIN {{ ref('fct_exhibitor_show') }} es ON sr.exhibitor_show_id = es.exhibitor_show_id
LEFT JOIN {{ ref('fct_exhibitor_show_cavy') }} esc ON es.exhibitor_show_id = esc.exhibitor_show_id
LEFT JOIN {{ ref('dim_cavy') }} c ON esc.cavy_id = c.cavy_id
LEFT JOIN {{ ref('dim_show') }} s ON es.show_id = s.show_id
WHERE sr.award IS NOT NULL
