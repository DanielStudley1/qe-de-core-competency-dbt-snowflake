{{ config(materialized='view', tags=['silver', 'staging']) }}

-- SILVER LAYER - STAGING SHOWMANSHIP_RESULT
-- Builds showmanship results from the input dataset

select
    row_number() over (order by sd.email, sd.source_file) as showmanship_result_id,
    es.exhibitor_show_id,
    null as division,
    null as award
from {{ ref('stg_show_data') }} sd
join {{ ref('stg_exhibitor') }} e on lower(sd.email) = lower(e.email)
join {{ ref('stg_exhibitor_show') }} es on e.exhibitor_id = es.exhibitor_id
    and es.source_file = sd.source_file
