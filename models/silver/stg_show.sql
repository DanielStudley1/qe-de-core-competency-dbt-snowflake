{{ config(materialized='view', tags=['silver', 'staging']) }}

-- SILVER LAYER - STAGING SHOW
-- Derives shows from the input file source names

select
    row_number() over (order by source_file) as show_id,
    source_file as name,
    min(date_trunc('day', registration_timestamp)) as show_date,
    'unknown' as location
from {{ ref('stg_show_data') }}
group by source_file
