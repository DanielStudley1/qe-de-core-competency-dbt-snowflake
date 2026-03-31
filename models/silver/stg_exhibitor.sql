{{ config(materialized='view', tags=['silver', 'staging']) }}

-- SILVER LAYER - STAGING EXHIBITOR
-- Derives exhibitors from seed input data

with exhibitors as (
    select
        lower(email) as email,
        exhibitor_name as name,
        county,
        age,
        grade,
        club,
        contact_email,
        contact_phone
    from {{ ref('stg_show_data') }}
    where email is not null
)

select
    row_number() over (order by email) as exhibitor_id,
    email,
    name,
    county,
    age,
    grade,
    club,
    contact_email,
    contact_phone
from exhibitors
