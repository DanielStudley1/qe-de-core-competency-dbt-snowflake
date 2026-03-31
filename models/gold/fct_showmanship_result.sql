{{ config(materialized='table', tags=['gold', 'fact']) }}

-- GOLD LAYER - FACT: SHOWMANSHIP_RESULT
-- Fact table for showmanship results

SELECT
    sr.showmanship_result_id,
    sr.exhibitor_show_id,
    sr.division,
    sr.award,
    es.exhibitor_id,
    es.show_id
FROM {{ ref('stg_showmanship_result') }} sr
LEFT JOIN {{ ref('stg_exhibitor_show') }} es ON sr.exhibitor_show_id = es.exhibitor_show_id
