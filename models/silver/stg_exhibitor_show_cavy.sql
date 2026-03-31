{{ config(materialized='view', tags=['silver', 'staging']) }}

-- SILVER LAYER - STAGING EXHIBITOR_SHOW_CAVY
-- Maps cavies to exhibitor-show records using the input dataset

with cavies as (
    select cavy_id, owner_exhibitor_id, source_file from {{ ref('stg_cavy') }}
),
exhibitor_show as (
    select exhibitor_show_id, exhibitor_id, source_file from {{ ref('stg_exhibitor_show') }}
)

select
    row_number() over (order by c.cavy_id, es.exhibitor_show_id) as exhibitor_show_cavy_id,
    es.exhibitor_show_id,
    c.cavy_id
from cavies c
join {{ ref('stg_exhibitor') }} e on c.owner_exhibitor_id = e.exhibitor_id
join exhibitor_show es on es.exhibitor_id = e.exhibitor_id and es.source_file = c.source_file
