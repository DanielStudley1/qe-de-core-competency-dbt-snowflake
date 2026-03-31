{{ config(materialized='table', tags=['gold', 'fact']) }}

-- GOLD LAYER - FACT: EXHIBITOR_SHOW
-- Fact table for exhibitor participation in shows

SELECT
    es.exhibitor_show_id,
    es.exhibitor_id,
    es.show_id,
    es.showmanship_level,
    es.costume_contest,
    es.showmanship_only,
    es.division,
    e.name AS exhibitor_name,
    s.name AS show_name,
    s.show_date
FROM {{ ref('stg_exhibitor_show') }} es
LEFT JOIN {{ ref('stg_exhibitor') }} e ON es.exhibitor_id = e.exhibitor_id
LEFT JOIN {{ ref('stg_show') }} s ON es.show_id = s.show_id
