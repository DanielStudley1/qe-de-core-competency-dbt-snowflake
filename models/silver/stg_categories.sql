{{ config(
    materialized='view',
    tags=['silver', 'staging']
) }}

-- ============================================================================
-- SILVER LAYER - STAGING CATEGORIES
-- ============================================================================
-- Transforms raw categories data into clean, standardized format
--
-- Transformations applied:
-- - String trimming and case standardization
-- - Data type casting (especially dates)
-- ============================================================================

WITH source AS (
    SELECT * FROM {{ source('raw', 'categories') }}
),

cleaned AS (
    SELECT
        category_id::INTEGER AS category_id,
        TRIM(UPPER(category_name)) AS category_name,
        TRIM(UPPER(department)) AS department,
        created_at::DATE AS created_at
    FROM source
)

SELECT * FROM cleaned