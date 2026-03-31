{{ config(materialized='table', tags=['gold', 'fact']) }}

-- GOLD LAYER - FACT: EXHIBITOR_SHOW_CAVY
-- Fact table for cavy participation in exhibitor shows

SELECT
    esc.exhibitor_show_cavy_id,
    esc.exhibitor_show_id,
    esc.cavy_id,
    es.exhibitor_id,
    es.show_id,
    to_varchar(c.tag) AS cavy_tag,
    to_varchar(c.breed) as breed,
    to_varchar(c.variety) as variety,
    to_varchar(c.age_class) as age_class
FROM {{ ref('stg_exhibitor_show_cavy') }} esc
LEFT JOIN {{ ref('stg_exhibitor_show') }} es ON esc.exhibitor_show_id = es.exhibitor_show_id
LEFT JOIN {{ ref('stg_cavy') }} c ON esc.cavy_id = c.cavy_id
