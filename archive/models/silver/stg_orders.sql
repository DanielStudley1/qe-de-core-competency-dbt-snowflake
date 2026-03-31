{{ config(
    materialized='view',
    tags=['silver', 'staging']
) }}

-- ============================================================================
-- SILVER LAYER - STAGING ORDERS (archived example)
-- ============================================================================
-- Example legacy staging model for orders
-- ============================================================================

-- Example query content here
