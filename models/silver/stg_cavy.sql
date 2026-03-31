{{ config(materialized='table', tags=['silver', 'staging']) }}

-- SILVER LAYER - STAGING CAVY
-- Explodes cavy columns into one row per animal from the input dataset

with source_data as (
    select * from {{ ref('stg_show_data') }}
),
expanded as (
    select
        lower(email) as email,
        to_varchar(source_file) as source_file,
        1 as seq,
        to_varchar(lower(trim(Cavy1_Tag))) as tag,
        to_varchar(lower(trim(Cavy1_Breed))) as breed,
        to_varchar(lower(trim(Cavy1_Sex))) as sex,
        to_varchar(lower(trim(Cavy1_Variety))) as variety,
        to_varchar(lower(trim(Cavy1_Age))) as age_class,
        to_varchar(lower(trim(Cavy1_BreedID))) as breed_id
    from source_data
    union all
    select
        lower(email) as email,
        to_varchar(source_file) as source_file,
        2 as seq,
        to_varchar(lower(trim(Cavy2_Tag))) as tag,
        to_varchar(lower(trim(Cavy2_Breed))) as breed,
        to_varchar(lower(trim(Cavy2_Sex))) as sex,
        to_varchar(lower(trim(Cavy2_Variety))) as variety,
        to_varchar(lower(trim(Cavy2_Age))) as age_class,
        to_varchar(lower(trim(Cavy2_BreedID))) as breed_id
    from source_data
    union all
    select
        lower(email) as email,
        to_varchar(source_file) as source_file,
        3 as seq,
        to_varchar(lower(trim(Cavy3_Tag))) as tag,
        to_varchar(lower(trim(Cavy3_Breed))) as breed,
        to_varchar(lower(trim(Cavy3_Sex))) as sex,
        to_varchar(lower(trim(Cavy3_Variety))) as variety,
        to_varchar(lower(trim(Cavy3_Age))) as age_class,
        to_varchar(lower(trim(Cavy3_BreedID))) as breed_id
    from source_data
    union all
    select
        lower(email) as email,
        to_varchar(source_file) as source_file,
        4 as seq,
        to_varchar(lower(trim(Cavy4_Tag))) as tag,
        to_varchar(lower(trim(Cavy4_Breed))) as breed,
        to_varchar(lower(trim(Cavy4_Sex))) as sex,
        to_varchar(lower(trim(Cavy4_Variety))) as variety,
        to_varchar(lower(trim(Cavy4_Age))) as age_class,
        to_varchar(lower(trim(Cavy4_BreedID))) as breed_id
    from source_data
    union all
    select
        lower(email) as email,
        to_varchar(source_file) as source_file,
        5 as seq,
        to_varchar(lower(trim(Cavy5_Tag))) as tag,
        to_varchar(lower(trim(Cavy5_Breed))) as breed,
        to_varchar(lower(trim(Cavy5_Sex))) as sex,
        to_varchar(lower(trim(Cavy5_Variety))) as variety,
        to_varchar(lower(trim(Cavy5_Age))) as age_class,
        to_varchar(lower(trim(Cavy5_BreedID))) as breed_id
    from source_data
    union all
    select
        lower(email) as email,
        to_varchar(source_file) as source_file,
        6 as seq,
        to_varchar(lower(trim(Cavy6_Tag))) as tag,
        to_varchar(lower(trim(Cavy6_Breed))) as breed,
        to_varchar(lower(trim(Cavy6_Sex))) as sex,
        to_varchar(lower(trim(Cavy6_Variety))) as variety,
        to_varchar(lower(trim(Cavy6_Age))) as age_class,
        to_varchar(lower(trim(Cavy6_BreedID))) as breed_id
    from source_data
),

deduped as (
    select
        expanded.*,
        row_number() over (
            partition by lower(email), lower(tag)
            order by source_file, seq
        ) as tag_rank
    from expanded
)

select
    md5(lower(concat(to_varchar(e.exhibitor_id), '|', tag))) as cavy_id,
    tag,
    breed,
    sex,
    variety,
    age_class,
    breed_id,
    e.exhibitor_id as owner_exhibitor_id,
    source_file
from deduped
join {{ ref('stg_exhibitor') }} e on lower(deduped.email) = lower(e.email)
where tag is not null and tag <> ''
  and tag_rank = 1
