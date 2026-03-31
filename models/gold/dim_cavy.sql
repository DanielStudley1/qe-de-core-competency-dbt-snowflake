{{ config(materialized='table', tags=['gold', 'dimension']) }}

-- GOLD LAYER - DIMENSION: CAVY
-- Business-ready cavy dimension

SELECT
    cavy_id,
    to_varchar(tag) as tag,
    to_varchar(breed) as breed,
    to_varchar(sex) as sex,
    to_varchar(variety) as variety,
    to_varchar(age_class) as age_class,
    owner_exhibitor_id
FROM {{ ref('stg_cavy') }}
