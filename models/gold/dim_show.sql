{{ config(materialized='table', tags=['gold', 'dimension']) }}

-- GOLD LAYER - DIMENSION: SHOW
-- Business-ready show dimension

SELECT
    show_id,
    name,
    show_date,
    location
FROM {{ ref('stg_show') }}
