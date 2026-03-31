{{ config(materialized='view', tags=['silver', 'staging']) }}

-- SILVER LAYER - STAGING EXHIBITOR_SHOW
-- Builds exhibitor-show relationships from the input dataset

with source_data as (
    select * from {{ ref('stg_show_data') }}
),
exhibitor_lookup as (
    select exhibitor_id, email from {{ ref('stg_exhibitor') }}
),
show_lookup as (
    select show_id, name from {{ ref('stg_show') }}
)

select
    row_number() over (order by sd.email, sd.source_file) as exhibitor_show_id,
    e.exhibitor_id,
    s.show_id,
    sd.showmanship_level,
    sd.costume_contest,
    sd.showmanship_only,
    null as division,
    sd.source_file
from source_data sd
join exhibitor_lookup e on lower(sd.email) = lower(e.email)
join show_lookup s on sd.source_file = s.name
