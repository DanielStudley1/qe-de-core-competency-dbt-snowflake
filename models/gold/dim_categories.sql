{{ config(
    materialized='table',
    tags=['gold', 'dimension']
) }}

-- ============================================================================
-- GOLD LAYER - DIMENSION: CATEGORIES
-- ============================================================================
-- Business-ready dimension table for product categories
-- ============================================================================

SELECT
    category_id,
    category_name,
    department,
    created_at
FROM {{ ref('stg_categories') }}
