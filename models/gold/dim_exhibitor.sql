{{ config(materialized='table', tags=['gold', 'dimension']) }}

-- GOLD LAYER - DIMENSION: EXHIBITOR
-- Business-ready exhibitor dimension

SELECT
    exhibitor_id,
    name,
    county,
    age,
    grade,
    club,
    contact_email,
    contact_phone
FROM {{ ref('stg_exhibitor') }}
